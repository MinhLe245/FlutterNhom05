class Product {
  int id;
  String title;
  dynamic price;
  String description;
  String image;
  String category;
  double rating;   
  int ratingCount; 

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
    required this.ratingCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: json['price'] ?? 0,
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      rating: (json['rating']?['rate'] ?? 0).toDouble(),
      ratingCount: json['rating']?['count'] ?? 0,
    );
  }
}
