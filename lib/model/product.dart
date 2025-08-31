class Product{
  final String name;
  final String description;
  final double price;
  final String category;
  final int stockQuantity;


  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.stockQuantity,
  });

  Product copyWith({
    String? name,
    String? description,
    double? price,
    String? category,
    int? stockQuantity,
  }) {
    return Product(
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      stockQuantity: stockQuantity ?? this.stockQuantity,
    );
  }
}