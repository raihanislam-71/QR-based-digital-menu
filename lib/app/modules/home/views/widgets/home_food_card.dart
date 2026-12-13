import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';
import '../../../../config/app_text_styles.dart';
import '../../models/menu_item_model.dart';

class HomeFoodCard extends StatelessWidget {
  final MenuItemModel item;
  final VoidCallback onTap;

  const HomeFoodCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: AppColors.black12, blurRadius: 8)],
        ),
        child: Stack(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: item.image,
                    width: 130,
                    height: 130,
                    fit: BoxFit.cover,
                    fadeInDuration: Duration.zero,
                    fadeOutDuration: Duration.zero,
                    placeholder: (context, url) => Container(
                      width: 130,
                      height: 130,
                      color: AppColors.grey200,
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 130,
                      height: 130,
                      color: AppColors.grey200,
                      child: const Icon(Icons.broken_image, color: AppColors.grey),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: AppTextStyles.cardTitle),
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.grey600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (item.hasDiscount)
                                  Text(
                                    "Tk ${item.price}",
                                    style: AppTextStyles.priceStrike,
                                  ),
                                Text(
                                  "Tk ${item.hasDiscount ? item.finalPrice.toStringAsFixed(0) : item.price}",
                                  style: AppTextStyles.priceMedium,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 18,
                                  color: AppColors.amber,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "${item.rating}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (item.hasDiscount)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomLeft: Radius.circular(13),
                    ),
                  ),
                  child: Text(
                    "${item.discount.toInt()}% OFF",
                    style: AppTextStyles.discountBadge,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
