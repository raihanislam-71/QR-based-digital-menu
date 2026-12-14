import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/responsive_helper.dart';
import '../controllers/home_controller.dart';
import 'widgets/home_banner_slider.dart';
import 'widgets/home_category_list.dart';
import 'widgets/home_food_card.dart';
import 'widgets/home_search_header.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.constrainWidth(
        context,
        child: CustomScrollView(
          slivers: [
            const HomeBannerSlider(),
            const HomeSearchHeader(),
            const HomeCategoryList(),
            GetBuilder<HomeController>(
              id: 'menu_list',
              builder: (ctrl) {
                if (ctrl.isMenuLoading) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final items = ctrl.filteredMenuItems;
                return SliverPadding(
                  padding: const EdgeInsets.all(15),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = items[index];
                        return HomeFoodCard(
                          item: item,
                          onTap: () => Get.toNamed(
                            AppRoutes.itemDetail,
                            arguments: item,
                          ),
                        );
                      },
                      childCount: items.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
