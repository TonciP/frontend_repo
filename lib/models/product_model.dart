class Product {
  final int id;
  final String sku;
  final String name;
  double price;
  final String currency;
  final int stock;

  Product({
    required this.id,
    required this.sku,
    required this.name,
    required this.price,
    required this.currency,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      sku: json['sku'],
      name: json['name'],
      price: json['price'].toDouble(),
      currency: json['currency'],
      stock: json['stock'],
    );
  }
}
