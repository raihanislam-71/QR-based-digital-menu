import 'dart:async';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class LoadingController extends GetxController {
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(const Duration(seconds: 4), () {
      Get.offNamed(AppRoutes.home);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
