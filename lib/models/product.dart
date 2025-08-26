class Product {
  final int id;
  final String title;
  final String description;
  final String image;
  final num price;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'] as int,
        title: j['title'] as String,
        description: j['description'] as String,
        image: (j['image'] ?? '') as String,
        price: (j['price'] as num),
      );
}
