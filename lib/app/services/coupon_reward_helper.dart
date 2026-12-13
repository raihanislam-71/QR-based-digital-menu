import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../config/app_constants.dart';
import '../widgets/coupon_reward_dialog.dart';

class CouponRewardHelper {
  CouponRewardHelper._();

  static DateTime? parseDate(dynamic raw) {
    try {
      return raw != null ? (raw as Timestamp).toDate() : null;
    } catch (_) {
      return null;
    }
  }

  static bool isAmountType(String minOrderType) {
    final n = minOrderType.toLowerCase().trim();
    return n == 'amount (tk)' || n == 'amount' || n == 'amount(tk)' || n == 'tk';
  }

  static bool isCountType(String minOrderType) {
    final n = minOrderType.toLowerCase().trim();
    return n == 'order count' || n == 'order' || n == 'count' || n == 'ordercount';
  }

  static Future<void> grantUserCoupon({
    required String targetUser,
    required String couponId,
    required Map<String, dynamic> coupon,
    required String couponType,
    required double minOrderValue,
    required String minOrderType,
  }) async {
    final String couponCode = coupon['couponCode'] ?? '';
    final int perUserLimit = coupon['perUserLimit'] ?? 1;
    final rawDisc = coupon['discountValue'] ?? coupon['value'];
    final double discVal = rawDisc is num ? rawDisc.toDouble() : 0.0;

    await FirebaseFirestore.instance
        .collection(AppConstants.userCouponsCollection)
        .add({
      'userId': targetUser,
      'couponId': couponId,
      'code': couponCode,
      'title': coupon['couponName'] ?? 'Reward',
      'couponType': couponType,
      'status': AppConstants.couponAvailable,
      'discountType': coupon['discountType'] ?? 'Amount',
      'value': discVal,
      'minOrder': minOrderValue,
      'minOrderType': minOrderType,
      'perUserLimit': perUserLimit,
      'usedCount': 0,
      'startDate': coupon['startDate'],
      'endDate': coupon['endDate'],
      'createdAt': FieldValue.serverTimestamp(),
    });

    Get.dialog(
      CouponRewardDialog(
        couponType: couponType,
        couponCode: couponCode,
        perUserLimit: perUserLimit,
      ),
      barrierDismissible: false,
    );
  }
}
