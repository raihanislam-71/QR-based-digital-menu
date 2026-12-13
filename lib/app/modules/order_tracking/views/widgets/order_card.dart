import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';
import '../../../../config/app_text_styles.dart';
import '../../models/order_model.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onCancel;

  const OrderCard({
    super.key,
    required this.order,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final Color cardColor = order.isPending
        ? AppColors.pendingOrderCardBg
        : AppColors.acceptedOrderCardBg;

    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Status: ${order.status.toUpperCase()}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: order.isPending
                    ? AppColors.orange800
                    : AppColors.green800,
              ),
            ),
            if (order.estimatedTime.isNotEmpty && !order.isPending)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "Estimated time: ${order.estimatedTime}",
                  style: const TextStyle(
                    color: AppColors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (order.unavailableMessage.isNotEmpty && !order.isPending)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  order.unavailableMessage,
                  style: const TextStyle(
                    color: AppColors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            const Divider(),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${item['name']}"),
                    Text("x ${item['quantity']}"),
                  ],
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 4.0,
                vertical: 2.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total: ${order.totalPrice} Tk",
                    style: AppTextStyles.priceMedium,
                  ),
                  if (order.isPending)
                    OutlinedButton(
                      onPressed: onCancel,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.redAccent),
                      ),
                      child: const Text(
                        "Cancel order",
                        style: TextStyle(color: AppColors.redAccent),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
