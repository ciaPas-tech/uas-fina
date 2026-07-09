class Product {
  final int id;
  final String title;
  final double price;
  final String category;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json["id"],

      title: json["title"],

      price: (json["price"] as num).toDouble(),

      category: json["category"],

      rating: (json["rating"] as num).toDouble(),
    );
  }
}
