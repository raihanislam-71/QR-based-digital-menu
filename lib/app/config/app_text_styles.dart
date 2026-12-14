import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle titleBold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle detailTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle priceLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static const TextStyle priceMedium = TextStyle(
    fontSize: 18,
    color: AppColors.primary,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle priceStrike = TextStyle(
    decoration: TextDecoration.lineThrough,
    color: AppColors.red,
    fontSize: 12,
  );

  static const TextStyle discountBadge = TextStyle(
    color: AppColors.white,
    fontSize: 13,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle buttonWhiteBold = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  static const TextStyle couponCode = TextStyle(
    color: AppColors.couponAccent,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.2,
  );
}
