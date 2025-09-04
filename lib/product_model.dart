import 'package:hive/hive.dart';

part 'product_model.g.dart'; // build_runner দিয়ে generate হবে

@HiveType(typeId: 0)
class HiveProduct extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  double price;

  @HiveField(4)
  String image;

  @HiveField(5)
  String category;

  HiveProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
  });
}

class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String image;
  final String category;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'] as String,
      image: json['image'],
      price: double.parse(json['price'].toString()),
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'description': description, 'price': price};
  }
}
