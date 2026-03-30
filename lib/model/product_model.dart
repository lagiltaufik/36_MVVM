class ProductModel {
  const ProductModel({required this.title, required this.price});

  final String title;
  final num price;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(title: json['title'], price: json['price']);
  }
}
