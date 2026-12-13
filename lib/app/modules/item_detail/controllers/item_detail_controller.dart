import 'package:get/get.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../home/models/menu_item_model.dart';

class ItemDetailController extends GetxController {
  late final MenuItemModel item;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is MenuItemModel) {
      item = args;
    } else if (args is Map<String, dynamic>) {
      item = MenuItemModel.fromMap(args);
    } else {
      item = MenuItemModel(
        name: '',
        image: '',
        description: '',
        category: '',
        price: 0,
      );
    }
  }

  void addToCart() {
    final discountedItem = MenuItemModel(
      name: item.name,
      image: item.image,
      description: item.description,
      category: item.category,
      price: item.finalPrice,
      discount: item.discount,
      rating: item.rating,
    );
    CartController.to.add(discountedItem);
    Get.back(result: true);
    Get.rawSnackbar(message: "Add To Cart!");
  }
}
