import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../utils/responsive_helper.dart';
import '../controllers/order_tracking_controller.dart';
import 'widgets/order_card.dart';

class OrderTrackingSheet extends GetView<OrderTrackingController> {
  final String tableNumber;

  const OrderTrackingSheet({super.key, required this.tableNumber});

  @override
  Widget build(BuildContext context) {
    return ResponsiveHelper.constrainWidth(
      context,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.grey300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                "Active Orders (Table: $tableNumber)",
                style: AppTextStyles.titleBold,
              ),
            ),
            Expanded(
              child: GetBuilder<OrderTrackingController>(
                id: 'orders_list',
                builder: (ctrl) {
                  if (ctrl.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (ctrl.activeOrders.isEmpty) {
                    return const Center(
                      child: Text(
                        "No active orders",
                        style: TextStyle(color: AppColors.grey),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: ctrl.activeOrders.length,
                    itemBuilder: (context, index) {
                      final order = ctrl.activeOrders[index];
                      return OrderCard(
                        order: order,
                        onCancel: () => ctrl.showCancelDialog(order.id),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
