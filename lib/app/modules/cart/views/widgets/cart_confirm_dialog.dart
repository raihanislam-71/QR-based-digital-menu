import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/app_colors.dart';
import '../../controllers/cart_controller.dart';

class CartConfirmDialog extends StatelessWidget {
  const CartConfirmDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();
    return AlertDialog(
      title: const Text("Confirm Order"),
      content: const Text("Are you sure you want to place this order?"),
      actions: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: () {
                    Get.back();
                    controller.selectCoupon();
                  },
                  child: const Text(
                    "Use Coupon",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: () async {
                    await controller.placeOrder("Order");
                    Get.back();
                    Get.dialog(
                      AlertDialog(
                        title: const Text("Order Place"),
                        content: const Text(
                          "Your order has been placed successfully",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              controller.clearCart();
                              Get.until((route) => route.isFirst);
                            },
                            child: const Text("OK"),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text(
                    "Order",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
