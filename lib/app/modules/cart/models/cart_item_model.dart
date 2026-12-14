import '../../home/models/menu_item_model.dart';

class CartItemModel {
  final MenuItemModel item;
  int quantity;

  CartItemModel({
    required this.item,
    required this.quantity,
  });

  Map<String, dynamic> toOrderItemMap() {
    return {
      'name': item.name,
      'price': item.price,
      'quantity': quantity,
    };
  }
}
