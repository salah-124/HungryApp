class ProductModel {
  int id;
  String name;
  String image;
  String desc;
  double price;
  // double quantity;
  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.desc,
    required this.price,
    // required this.quantity,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['title'] ?? '',
      image: json['images'] ?? '',
      desc: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
   
    );
  }
}
