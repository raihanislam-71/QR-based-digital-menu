import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';
import '../../../../config/app_text_styles.dart';
import '../../models/coupon_model.dart';

class CouponCard extends StatelessWidget {
  final CouponModel coupon;
  final String remainingDaysText;
  final VoidCallback onUse;

  const CouponCard({
    super.key,
    required this.coupon,
    required this.remainingDaysText,
    required this.onUse,
  });

  @override
  Widget build(BuildContext context) {
    final bool isAmount = coupon.discountType == "Amount" ||
        coupon.discountType == "Amount (Tk)";

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.couponCardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(coupon.code, style: AppTextStyles.couponCode),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.couponAccent,
                  foregroundColor: AppColors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: onUse,
                child: const Text(
                  "USE",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            isAmount
                ? "${coupon.value.toStringAsFixed(0)} Tk Discount"
                : "${coupon.value.toStringAsFixed(0)}% OFF",
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _customChip(
                coupon.couponType,
                AppColors.chipTypeBg,
                AppColors.chipTypeText,
              ),
              _customChip(
                "ACTIVE",
                AppColors.chipActiveBg,
                AppColors.chipActiveText,
              ),
              _customChip(
                "LIMIT : ${coupon.perUserLimit}",
                AppColors.chipLimitBg,
                AppColors.chipLimitText,
              ),
              _customChip(
                remainingDaysText,
                AppColors.chipExpiryBg,
                AppColors.chipExpiryText,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _customChip(String label, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
