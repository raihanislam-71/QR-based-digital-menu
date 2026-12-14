import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/app_colors.dart';

class CouponRewardDialog extends StatefulWidget {
  final String couponType;
  final String couponCode;
  final int perUserLimit;

  const CouponRewardDialog({
    super.key,
    required this.couponType,
    required this.couponCode,
    required this.perUserLimit,
  });

  @override
  State<CouponRewardDialog> createState() => _CouponRewardDialogState();
}

class _CouponRewardDialogState extends State<CouponRewardDialog> {
  bool _isClaimed = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      backgroundColor: AppColors.couponCardBg,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.card_membership,
              color: AppColors.couponAccent,
              size: 60,
            ),
            const SizedBox(height: 15),
            const Text(
              "CONGRATULATIONS! 🎉",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "You unlocked a ${widget.couponType.toUpperCase()} coupon!",
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.grey, fontSize: 14),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.couponAccent, width: 1.5),
              ),
              child: Text(
                widget.couponCode,
                style: const TextStyle(
                  color: AppColors.couponAccent,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.primary, width: 0.8),
              ),
              child: Text(
                "Usage Limit: ${widget.perUserLimit} ${widget.perUserLimit > 1 ? 'Times' : 'Time'}",
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _isClaimed ? AppColors.grey : AppColors.couponAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: _isClaimed
                    ? null
                    : () {
                        setState(() => _isClaimed = true);
                        Get.back();
                        Get.rawSnackbar(
                          message: "🎁 Coupon ${widget.couponCode} Claimed!",
                          backgroundColor: AppColors.green700,
                        );
                      },
                child: Text(
                  _isClaimed ? "PROCESSING..." : "CLAIM NOW",
                  style: const TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
