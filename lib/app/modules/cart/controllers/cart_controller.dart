import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../config/app_constants.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/user_helper.dart';
import '../../home/models/menu_item_model.dart';
import '../models/cart_item_model.dart';

class CartController extends GetxController {
  static CartController get to => Get.find<CartController>();

  final List<CartItemModel> items = [];
  final RxInt itemCount = 0.obs;

  Map<String, dynamic>? appliedCoupon;
  double couponDiscount = 0.0;

  void add(MenuItemModel item) {
    final existing = items.where((c) => c.item.name == item.name);
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      items.add(CartItemModel(item: item, quantity: 1));
    }
    itemCount.value = items.length;
    update(['cart_list', 'cart_total']);
  }

  void incrementQuantity(int index) {
    items[index].quantity++;
    update(['cart_list', 'cart_total']);
  }

  void decrementQuantity(int index) {
    if (items[index].quantity > 1) {
      items[index].quantity--;
    } else {
      items.removeAt(index);
    }
    itemCount.value = items.length;
    update(['cart_list', 'cart_total']);
  }

  void clearCart() {
    items.clear();
    appliedCoupon = null;
    couponDiscount = 0.0;
    itemCount.value = 0;
    update(['cart_list', 'cart_total']);
  }

  double get cartSubTotal =>
      items.fold(0.0, (total, c) => total + (c.item.price * c.quantity));

  double calculateTotal(double subTotal) {
    if (appliedCoupon != null) {
      final rawMin = appliedCoupon!['minOrder'];
      final double minOrder = rawMin is num ? rawMin.toDouble() : 0.0;
      final rawVal = appliedCoupon!['value'];
      final double couponValue = rawVal is num ? rawVal.toDouble() : 0.0;

      if (subTotal >= minOrder) {
        final type = appliedCoupon!['discountType'].toString().toLowerCase();
        if (type == 'percentage' || type == '%') {
          couponDiscount = subTotal * (couponValue / 100);
        } else {
          couponDiscount = couponValue;
        }
      } else {
        couponDiscount = 0.0;
      }
    } else {
      couponDiscount = 0.0;
    }
    final double finalTotal = subTotal - couponDiscount;
    return finalTotal < 0 ? 0.0 : finalTotal;
  }

  Future<void> selectCoupon() async {
    final selectedCoupon = await Get.toNamed(AppRoutes.couponOffer);
    if (selectedCoupon != null && selectedCoupon is Map<String, dynamic>) {
      appliedCoupon = selectedCoupon;
      update(['cart_total']);
      Get.rawSnackbar(
        message: "Coupon ${selectedCoupon['code']} Applied",
      );
    }
  }

  Future<void> placeOrder(String paymentMethod) async {
    final prefs = await SharedPreferences.getInstance();
    final String? tableNo = prefs.getString(AppConstants.prefSelectedTable);
    final String deviceUserId = await UserHelper.getDeviceUserId();

    await FirebaseFirestore.instance
        .collection(AppConstants.ordersCollection)
        .add({
      'tableNumber': tableNo,
      'userId': deviceUserId,
      'item': items.map((e) => e.toOrderItemMap()).toList(),
      'totalPrice': calculateTotal(cartSubTotal),
      'status': AppConstants.statusPending,
      'estimatedTime': '',
      'couponChecked': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    await _updateCouponUsage();
  }

  Future<void> _updateCouponUsage() async {
    if (appliedCoupon == null || appliedCoupon!['id'] == null) return;
    final String userCouponDocId = appliedCoupon!['id'];

    try {
      final snap = await FirebaseFirestore.instance
          .collection(AppConstants.userCouponsCollection)
          .doc(userCouponDocId)
          .get();

      if (snap.exists) {
        final data = snap.data() as Map<String, dynamic>;
        final int currentUsedCount = data['usedCount'] ?? 0;
        final int perUserLimit = data['perUserLimit'] ?? 1;
        final int newUsedCount = currentUsedCount + 1;

        if (newUsedCount >= perUserLimit) {
          await FirebaseFirestore.instance
              .collection(AppConstants.userCouponsCollection)
              .doc(userCouponDocId)
              .update({
            'usedCount': newUsedCount,
            'status': AppConstants.couponUsed,
          });
          debugPrint("🛑 [COUPON] Limit reached! Status marked as used.");
        } else {
          await FirebaseFirestore.instance
              .collection(AppConstants.userCouponsCollection)
              .doc(userCouponDocId)
              .update({'usedCount': newUsedCount});
          debugPrint("📉 [COUPON] Used count incremented to: $newUsedCount");
        }
      }
    } catch (e) {
      debugPrint("💥 [COUPON ERROR] Error updating user coupon count: $e");
    }
  }
}
