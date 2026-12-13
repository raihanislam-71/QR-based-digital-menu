class MenuItemModel {
  final String name;
  final String image;
  final String description;
  final String category;
  final double price;
  final double discount;
  final double rating;

  MenuItemModel({
    required this.name,
    required this.image,
    required this.description,
    required this.category,
    required this.price,
    this.discount = 0.0,
    this.rating = 4.5,
  });

  double get finalPrice => price - (price * (discount / 100));
  bool get hasDiscount => discount > 0;

  factory MenuItemModel.fromMap(Map<String, dynamic> map) {
    return MenuItemModel(
      name: (map['name'] ?? '').toString(),
      image: (map['imageUrl'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      category: (map['category'] ?? '').toString(),
      price: double.tryParse(map['price']?.toString() ?? '0') ?? 0.0,
      discount: double.tryParse(map['discount']?.toString() ?? '0') ?? 0.0,
      rating: double.tryParse(map['rating']?.toString() ?? '4.5') ?? 4.5,
    );
  }
}
