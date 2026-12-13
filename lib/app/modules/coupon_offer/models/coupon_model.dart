import 'package:cloud_firestore/cloud_firestore.dart';

class CouponModel {
  final String id;
  final String code;
  final String discountType;
  final double value;
  final double minOrder;
  final String couponType;
  final int perUserLimit;
  final int usedCount;
  final dynamic startDate;
  final dynamic endDate;

  CouponModel({
    required this.id,
    required this.code,
    required this.discountType,
    required this.value,
    required this.minOrder,
    required this.couponType,
    required this.perUserLimit,
    required this.usedCount,
    this.startDate,
    this.endDate,
  });

  factory CouponModel.fromDoc(QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final rawValue = data['value'];
    final rawMinOrder = data['minOrder'];

    return CouponModel(
      id: doc.id,
      code: (data['code'] ?? 'CODE').toString(),
      discountType: (data['discountType'] ?? 'Amount').toString(),
      value: rawValue is num ? rawValue.toDouble() : 0.0,
      minOrder: rawMinOrder is num ? rawMinOrder.toDouble() : 0.0,
      couponType: (data['couponType'] ?? 'Reward').toString(),
      perUserLimit: data['perUserLimit'] ?? 1,
      usedCount: data['usedCount'] ?? 0,
      startDate: data['startDate'],
      endDate: data['endDate'],
    );
  }

  Map<String, dynamic> toSelectionResult() {
    return {
      'id': id,
      'code': code,
      'discountType': discountType,
      'value': value,
      'minOrder': minOrder,
    };
  }
}
