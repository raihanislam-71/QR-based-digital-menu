import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/app_colors.dart';
import '../../../home/models/menu_item_model.dart';

class ItemDetailImageHeader extends StatelessWidget {
  final MenuItemModel item;

  const ItemDetailImageHeader({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          item.image,
          width: double.infinity,
          height: 300,
          fit: BoxFit.cover,
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back, color: AppColors.black),
                    iconSize: 20,
                  ),
                ),
                CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.favorite,
                      color: AppColors.redAccent,
                    ),
                    iconSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (item.hasDiscount)
          Positioned(
            bottom: 20,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: const BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: Text(
                "${item.discount}% OFF",
                style: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
