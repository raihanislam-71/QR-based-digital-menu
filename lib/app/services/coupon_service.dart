import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../config/app_constants.dart';
import '../utils/user_helper.dart';
import 'coupon_reward_helper.dart';

class CouponService extends GetxService {
  static CouponService get to => Get.find<CouponService>();

  bool _isLockActive = false;
  StreamSubscription<QuerySnapshot>? _orderSubscription;

  Future<void> startListeningToOrders() async {
    final String targetUser = await UserHelper.getDeviceUserId();
    debugPrint("🔍 [COUPON SERVICE] Listener started for User: $targetUser");

    _orderSubscription?.cancel();
    _orderSubscription = FirebaseFirestore.instance
        .collection(AppConstants.ordersCollection)
        .where('userId', isEqualTo: targetUser)
        .where('status', isEqualTo: AppConstants.statusAccepted)
        .snapshots()
        .listen((snapshot) {
      for (final doc in snapshot.docs) {
        final orderData = doc.data();
        if (orderData['couponChecked'] == null ||
            orderData['couponChecked'] == false) {
          FirebaseFirestore.instance
              .collection(AppConstants.ordersCollection)
              .doc(doc.id)
              .update({'couponChecked': true});
          _checkAndRewardCoupon(doc.id, targetUser);
        }
      }
    });
  }

  Future<void> _checkAndRewardCoupon(String orderId, String targetUser) async {
    if (_isLockActive) return;
    _isLockActive = true;

    try {
      final freshOrderSnap = await FirebaseFirestore.instance
          .collection(AppConstants.ordersCollection)
          .doc(orderId)
          .get();
      if (!freshOrderSnap.exists) return;

      final adminCoupons = await FirebaseFirestore.instance
          .collection(AppConstants.couponsCollection)
          .where('status', isEqualTo: true)
          .get();

      for (final doc in adminCoupons.docs) {
        if (await _evaluateCoupon(doc, targetUser)) break;
      }
    } catch (e) {
      debugPrint("💥 Global Coupon reward error: $e");
    } finally {
      _isLockActive = false;
    }
  }

  Future<bool> _evaluateCoupon(
    QueryDocumentSnapshot doc,
    String targetUser,
  ) async {
    final coupon = doc.data() as Map<String, dynamic>;
    final String couponId = doc.id;
    final String couponType =
        (coupon['couponType'] ?? '').toString().toLowerCase().trim();
    final int perUserLimit = coupon['perUserLimit'] ?? 1;
    final String minOrderType = (coupon['minOrderType'] ?? '').toString().trim();

    final rawMinOrder = coupon['minOrder'] ?? coupon['minOrderValue'];
    final double minOrderValue =
        rawMinOrder is num ? rawMinOrder.toDouble() : 0.0;

    final DateTime? startDate = CouponRewardHelper.parseDate(coupon['startDate']);
    final DateTime? endDate = CouponRewardHelper.parseDate(coupon['endDate']);

    if (couponType != 'new') {
      if (startDate == null || endDate == null) return false;
      final now = DateTime.now();
      if (!(now.isAfter(startDate) &&
          now.isBefore(endDate.add(const Duration(days: 1))))) {
        return false;
      }
    }

    final existingRewards = await FirebaseFirestore.instance
        .collection(AppConstants.userCouponsCollection)
        .where('userId', isEqualTo: targetUser)
        .where('couponId', isEqualTo: couponId)
        .get();
    if (existingRewards.docs.length >= perUserLimit) return false;

    final matched = await _matchesCondition(
      couponType: couponType,
      targetUser: targetUser,
      minOrderType: minOrderType,
      minOrderValue: minOrderValue,
      startDate: startDate,
      endDate: endDate,
    );
    if (!matched) return false;

    await CouponRewardHelper.grantUserCoupon(
      targetUser: targetUser,
      couponId: couponId,
      coupon: coupon,
      couponType: couponType,
      minOrderValue: minOrderValue,
      minOrderType: minOrderType,
    );
    return true;
  }

  Future<bool> _matchesCondition({
    required String couponType,
    required String targetUser,
    required String minOrderType,
    required double minOrderValue,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (couponType == 'new') {
      final newUserOrders = await FirebaseFirestore.instance
          .collection(AppConstants.ordersCollection)
          .where('userId', isEqualTo: targetUser)
          .where('status', isEqualTo: AppConstants.statusAccepted)
          .get();
      return newUserOrders.docs.length == 1;
    }

    final matchedOrders = await FirebaseFirestore.instance
        .collection(AppConstants.ordersCollection)
        .where('userId', isEqualTo: targetUser)
        .where('status', isEqualTo: AppConstants.statusAccepted)
        .where('createdAt',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startDate!))
        .where('createdAt',
            isLessThanOrEqualTo:
                Timestamp.fromDate(endDate!.add(const Duration(days: 1))))
        .get();

    if (CouponRewardHelper.isAmountType(minOrderType)) {
      for (final orderDoc in matchedOrders.docs) {
        final price = orderDoc.data()['totalPrice'];
        if ((price is num ? price.toDouble() : 0.0) >= minOrderValue) {
          return true;
        }
      }
      return false;
    } else if (CouponRewardHelper.isCountType(minOrderType)) {
      return matchedOrders.docs.length >= minOrderValue.toInt();
    }
    return false;
  }

  @override
  void onClose() {
    _orderSubscription?.cancel();
    super.onClose();
  }
}
