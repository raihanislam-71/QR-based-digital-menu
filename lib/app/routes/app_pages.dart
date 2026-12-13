import 'package:get/get.dart';
import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/coupon_offer/bindings/coupon_offer_binding.dart';
import '../modules/coupon_offer/views/coupon_offer_view.dart';
import '../modules/deep_link/bindings/deep_link_binding.dart';
import '../modules/deep_link/views/deep_link_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/item_detail/bindings/item_detail_binding.dart';
import '../modules/item_detail/views/item_detail_view.dart';
import '../modules/loading/bindings/loading_binding.dart';
import '../modules/loading/views/loading_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.deepLink,
      page: () => const DeepLinkView(),
      binding: DeepLinkBinding(),
    ),
    GetPage(
      name: AppRoutes.loading,
      page: () => const LoadingView(),
      binding: LoadingBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.itemDetail,
      page: () => const ItemDetailView(),
      binding: ItemDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: AppRoutes.couponOffer,
      page: () => const CouponOfferView(),
      binding: CouponOfferBinding(),
    ),
  ];
}
