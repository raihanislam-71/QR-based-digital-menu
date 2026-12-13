import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_colors.dart';
import '../../../utils/responsive_helper.dart';
import '../controllers/coupon_offer_controller.dart';
import 'widgets/coupon_card.dart';

class CouponOfferView extends GetView<CouponOfferController> {
  const CouponOfferView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CouponOfferController>(
      id: 'coupon_body',
      builder: (ctrl) {
        if (ctrl.isLoadingUser) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              "Coupon Offer",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: AppColors.scaffoldBg,
            foregroundColor: AppColors.black,
            elevation: 0,
          ),
          backgroundColor: AppColors.scaffoldBg,
          body: ResponsiveHelper.constrainWidth(
            context,
            child: _buildBody(ctrl),
          ),
        );
      },
    );
  }

  Widget _buildBody(CouponOfferController ctrl) {
    if (ctrl.isCouponsLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!ctrl.hasAnyCoupons) {
      return const Center(
        child: Text(
          "No coupons available.",
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }
    if (ctrl.activeCoupons.isEmpty) {
      return const Center(
        child: Text(
          "No active coupon found",
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      itemCount: ctrl.activeCoupons.length,
      itemBuilder: (context, index) {
        final coupon = ctrl.activeCoupons[index];
        return CouponCard(
          coupon: coupon,
          remainingDaysText: ctrl.getRemainingDay(coupon.endDate),
          onUse: () => ctrl.selectCoupon(coupon),
        );
      },
    );
  }
}
