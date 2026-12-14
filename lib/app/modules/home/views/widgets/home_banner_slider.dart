import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/app_colors.dart';
import '../../controllers/home_controller.dart';

class HomeBannerSlider extends StatelessWidget {
  const HomeBannerSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 230,
      pinned: false,
      flexibleSpace: FlexibleSpaceBar(
        background: GetBuilder<HomeController>(
          id: 'banners',
          builder: (ctrl) {
            if (ctrl.isBannersLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (ctrl.bannerUrls.isEmpty) {
              return Container(
                color: AppColors.grey200,
                child: const Center(child: Text("No Banners Available")),
              );
            }
            return Stack(
              alignment: Alignment.bottomCenter,
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    height: double.infinity,
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 5),
                    viewportFraction: 1.0,
                    onPageChanged: (index, reason) =>
                        ctrl.updateBannerIndex(index),
                  ),
                  items: ctrl.bannerUrls.map((url) {
                    return CachedNetworkImage(
                      imageUrl: url,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      fadeInDuration: Duration.zero,
                      fadeOutDuration: Duration.zero,
                      placeholder: (context, url) => const SizedBox.shrink(),
                      errorWidget: (context, url, error) =>
                          const SizedBox.shrink(),
                    );
                  }).toList(),
                ),
                Positioned(
                  bottom: 15,
                  child: GetBuilder<HomeController>(
                    id: 'banner_dots',
                    builder: (dotsCtrl) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            dotsCtrl.bannerUrls.asMap().entries.map((entry) {
                          final isActive =
                              dotsCtrl.currentBannerIndex == entry.key;
                          return Container(
                            width: 8.0,
                            height: 8.0,
                            margin:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.white.withValues(
                                alpha: isActive ? 0.9 : 0.4,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
