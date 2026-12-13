import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../utils/responsive_helper.dart';
import '../controllers/item_detail_controller.dart';
import 'widgets/item_detail_image_header.dart';

class ItemDetailView extends GetView<ItemDetailController> {
  const ItemDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final item = controller.item;
    return Scaffold(
      body: ResponsiveHelper.constrainWidth(
        context,
        child: Column(
          children: [
            ItemDetailImageHeader(item: item),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: AppTextStyles.detailTitle,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.primary,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                size: 16,
                                color: AppColors.white,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "${item.rating}",
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.category,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.grey600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text("Description", style: AppTextStyles.titleBold),
                    const SizedBox(height: 12),
                    Text(
                      item.description.isEmpty
                          ? "No description available,"
                          : item.description,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: AppColors.grey700,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Price",
                              style: TextStyle(color: AppColors.grey600),
                            ),
                            if (item.hasDiscount)
                              Text(
                                "Tk ${item.price}",
                                style: AppTextStyles.priceStrike.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                            Text(
                              "Tk ${item.hasDiscount ? item.finalPrice.toStringAsFixed(0) : item.price}",
                              style: AppTextStyles.priceLarge,
                            ),
                          ],
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            onPressed: controller.addToCart,
                            child: const Text(
                              'Add To Cart',
                              style: AppTextStyles.buttonWhiteBold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
