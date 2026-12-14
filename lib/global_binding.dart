import 'package:get/get.dart';
import 'app/modules/cart/controllers/cart_controller.dart';
import 'app/modules/order_tracking/controllers/order_tracking_controller.dart';
import 'app/services/coupon_service.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
    Get.lazyPut<CouponService>(() => CouponService(), fenix: true);
    Get.lazyPut<OrderTrackingController>(
      () => OrderTrackingController(),
      fenix: true,
    );
  }
}
