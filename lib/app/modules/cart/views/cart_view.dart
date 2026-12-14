import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_colors.dart';
import '../../../utils/responsive_helper.dart';
import '../controllers/cart_controller.dart';
import 'widgets/cart_checkout_bar.dart';
import 'widgets/cart_item_tile.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Cart",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.black),
        actions: [
          IconButton(
            onPressed: controller.selectCoupon,
            icon: const Icon(
              Icons.confirmation_num_outlined,
              color: AppColors.black,
              size: 28,
            ),
          ),
        ],
      ),
      body: ResponsiveHelper.constrainWidth(
        context,
        child: GetBuilder<CartController>(
          id: 'cart_list',
          builder: (ctrl) {
            if (ctrl.items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 100,
                      color: AppColors.grey300,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Your cart is empty",
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColors.grey600,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: ctrl.items.length,
                    itemBuilder: (context, index) => CartItemTile(
                      cartItem: ctrl.items[index],
                      onIncrement: () => ctrl.incrementQuantity(index),
                      onDecrement: () => ctrl.decrementQuantity(index),
                    ),
                  ),
                ),
                const CartCheckoutBar(),
              ],
            );
          },
        ),
      ),
    );
  }
}
