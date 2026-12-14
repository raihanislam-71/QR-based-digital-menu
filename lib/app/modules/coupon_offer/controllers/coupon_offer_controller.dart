import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../config/app_constants.dart';
import '../models/coupon_model.dart';

class CouponOfferController extends GetxController {
  String currentUserId = "";
  bool isLoadingUser = true;
  bool isCouponsLoading = true;
  bool hasAnyCoupons = false;
  List<CouponModel> activeCoupons = [];

  StreamSubscription<QuerySnapshot>? _couponsSub;

  @override
  void onInit() {
    super.onInit();
    _loadDeviceUserId();
  }

  Future<void> _loadDeviceUserId() async {
    final prefs = await SharedPreferences.getInstance();
    currentUserId = prefs.getString(AppConstants.prefDeviceUserId) ??
        AppConstants.defaultGuestId;
    isLoadingUser = false;
    update(['coupon_body']);
    _listenUserCoupons();
  }

  void _listenUserCoupons() {
    _couponsSub?.cancel();
    _couponsSub = FirebaseFirestore.instance
        .collection(AppConstants.userCouponsCollection)
        .where('userId', isEqualTo: currentUserId)
        .where('status', isEqualTo: AppConstants.couponAvailable)
        .snapshots()
        .listen((snapshot) {
      hasAnyCoupons = snapshot.docs.isNotEmpty;
      final activeDocs = _filterActiveDocs(snapshot.docs);
      activeCoupons = activeDocs.map((d) => CouponModel.fromDoc(d)).toList();
      isCouponsLoading = false;
      if (activeDocs.isNotEmpty) {
        _markCouponsAsRead(activeDocs);
      }
      update(['coupon_body']);
    });
  }

  bool isCouponLiveAndActive(
    dynamic startData,
    dynamic endData,
    bool adminStatus,
  ) {
    if (!adminStatus) return false;
    if (endData == null) return true;

    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final end = (endData as Timestamp).toDate();
      final endDate = DateTime(end.year, end.month, end.day);

      if (startData != null) {
        final start = (startData as Timestamp).toDate();
        final startDate = DateTime(start.year, start.month, start.day);
        if (today.isBefore(startDate)) return false;
      }

      if (today.isAfter(endDate.add(const Duration(days: 1)))) {
        return false;
      }
      return true;
    } catch (e) {
      debugPrint("Coupon date parsing error: $e");
      return false;
    }
  }

  String getRemainingDay(dynamic endDateData) {
    if (endDateData == null) return "NO LIMIT";
    try {
      final expiry = (endDateData as Timestamp).toDate();
      final now = DateTime.now();
      final expiryOnlyDate = DateTime(expiry.year, expiry.month, expiry.day);
      final nowOnlyDate = DateTime(now.year, now.month, now.day);
      final difference = expiryOnlyDate.difference(nowOnlyDate);

      if (difference.isNegative) return "EXPIRED";
      if (difference.inDays == 0) return "EXPIRES TODAY";
      if (difference.inDays == 1) return "1 DAY LEFT";
      return "${difference.inDays} DAYS LEFT";
    } catch (_) {
      return "N/A";
    }
  }

  List<QueryDocumentSnapshot> _filterActiveDocs(
    List<QueryDocumentSnapshot> docs,
  ) {
    return docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>;
      final int usedCount = data['usedCount'] ?? 0;
      final int perUserLimit = data['perUserLimit'] ?? 1;
      final bool isLimitValid = usedCount < perUserLimit;
      final bool isDateValid = isCouponLiveAndActive(
        data['startDate'],
        data['endDate'],
        true,
      );
      return isLimitValid && isDateValid;
    }).toList();
  }

  void _markCouponsAsRead(List<QueryDocumentSnapshot> docs) {
    for (final doc in docs) {
      final data = doc.data() as Map<String, dynamic>;
      final List viewedUsers = data['viewedBy'] ?? [];
      if (!viewedUsers.contains(currentUserId)) {
        doc.reference.update({
          'viewedBy': FieldValue.arrayUnion([currentUserId]),
        });
      }
    }
  }

  void selectCoupon(CouponModel coupon) {
    Get.back(result: coupon.toSelectionResult());
  }

  @override
  void onClose() {
    _couponsSub?.cancel();
    super.onClose();
  }
}
