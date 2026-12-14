import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../config/app_constants.dart';

class OrderModel {
  final String id;
  final String status;
  final List<dynamic> items;
  final String estimatedTime;
  final String unavailableMessage;
  final dynamic totalPrice;

  OrderModel({
    required this.id,
    required this.status,
    required this.items,
    required this.estimatedTime,
    required this.unavailableMessage,
    required this.totalPrice,
  });

  bool get isPending => status == AppConstants.statusPending;

  factory OrderModel.fromDoc(QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrderModel(
      id: doc.id,
      status: (data['status'] ?? AppConstants.statusPending).toString(),
      items: data['item'] as List? ?? [],
      estimatedTime: (data['estimatedTime'] ?? '').toString(),
      unavailableMessage: (data['unavailableMessage'] ?? '').toString(),
      totalPrice: data['totalPrice'] ?? '',
    );
  }
}
