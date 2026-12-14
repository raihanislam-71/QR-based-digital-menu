import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/app_colors.dart';
import '../../../../config/app_constants.dart';
import '../../../../routes/app_routes.dart';
import '../../../cart/controllers/cart_controller.dart';
import '../../../order_tracking/views/order_tracking_sheet.dart';
import '../../controllers/home_controller.dart';
import 'icon_badge_button.dart';

class HomeSearchHeader extends StatelessWidget {
  const HomeSearchHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCtrl = Get.find<HomeController>();
    final cartCtrl = Get.find<CartController>();

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 3),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: AppColors.black12, blurRadius: 8),
                  ],
                ),
                child: TextField(
                  onChanged: homeCtrl.updateSearchQuery,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search for dishes",
                    prefixIcon: Icon(Icons.search),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Obx(
              () => IconBadgeButton(
                icon: Icons.shopping_cart,
                iconSize: 30,
                count: cartCtrl.itemCount.value,
                onTap: () => Get.toNamed(AppRoutes.cart),
              ),
            ),
            const SizedBox(width: 10),
            GetBuilder<HomeController>(
              id: 'notifications',
              builder: (ctrl) {
                return IconBadgeButton(
                  icon: Icons.notifications_active,
                  count: ctrl.pendingOrderCount,
                  onTap: () {
                    Get.bottomSheet(
                      OrderTrackingSheet(
                        tableNumber: ctrl.scannedTable ??
                            AppConstants.defaultTableNumber,
                      ),
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
