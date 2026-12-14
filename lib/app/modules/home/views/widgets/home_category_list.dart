import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/app_colors.dart';
import '../../controllers/home_controller.dart';

class HomeCategoryList extends StatelessWidget {
  const HomeCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: GetBuilder<HomeController>(
        id: 'categories',
        builder: (ctrl) {
          if (ctrl.isMenuLoading) return const SizedBox(height: 60);
          return SizedBox(
            height: 60,
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 20, top: 10, bottom: 5),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: ctrl.categories.length,
              itemBuilder: (context, index) {
                final category = ctrl.categories[index];
                final isSelected = ctrl.selectedCategory == category;
                return GestureDetector(
                  onTap: () => ctrl.selectCategory(category),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(color: AppColors.black12, blurRadius: 4),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected
                              ? AppColors.white
                              : AppColors.black87,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
