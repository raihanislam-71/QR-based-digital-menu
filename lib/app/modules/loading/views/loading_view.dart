import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_assets.dart';
import '../../../config/app_colors.dart';
import '../controllers/loading_controller.dart';

class LoadingView extends GetView<LoadingController> {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.welcomeAnimation,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
