import 'package:get/get.dart';
import '../controllers/coupon_offer_controller.dart';

class CouponOfferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CouponOfferController>(() => CouponOfferController());
  }
}
