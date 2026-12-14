import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_constants.dart';
import '../models/order_model.dart';

class OrderTrackingController extends GetxController {
  bool isLoading = true;
  List<OrderModel> activeOrders = [];
  StreamSubscription<QuerySnapshot>? _ordersSub;

  @override
  void onInit() {
    super.onInit();
    _listenActiveOrders();
  }

  void _listenActiveOrders() {
    _ordersSub = FirebaseFirestore.instance
        .collection(AppConstants.ordersCollection)
        .where(
          'status',
          whereIn: [AppConstants.statusPending, AppConstants.statusAccepted],
        )
        .snapshots()
        .listen((snapshot) {
      final docs = _sortOrders(snapshot.docs.toList());
      activeOrders = docs.map((d) => OrderModel.fromDoc(d)).toList();
      isLoading = false;
      update(['orders_list']);
    });
  }

  List<QueryDocumentSnapshot> _sortOrders(List<QueryDocumentSnapshot> docs) {
    docs.sort((a, b) {
      final aData = a.data() as Map<String, dynamic>;
      final bData = b.data() as Map<String, dynamic>;
      if (aData['createdAt'] != null && bData['createdAt'] != null) {
        final aTime = aData['createdAt'] as Timestamp;
        final bTime = bData['createdAt'] as Timestamp;
        return bTime.compareTo(aTime);
      }
      return b.id.compareTo(a.id);
    });
    return docs;
  }

  void showCancelDialog(String orderId) {
    Get.dialog(
      AlertDialog(
        title: const Text("Cancel Order?"),
        content: const Text("Are you sure you want to cancel this order?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection(AppConstants.ordersCollection)
                  .doc(orderId)
                  .delete();
              Get.back();
            },
            child: const Text("Yes", style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    _ordersSub?.cancel();
    super.onClose();
  }
}
