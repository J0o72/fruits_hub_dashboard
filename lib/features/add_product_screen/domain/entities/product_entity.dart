import 'dart:io';

class ProductEntity {
  final String name;
  final String code;
  final String description;
  final num price;
  final File image;
  final bool isFeatured;
  String? imageUrl;

  ProductEntity({
    required this.name,
    required this.code,
    required this.description,
    required this.image,
    this.imageUrl,
    required this.isFeatured,
    required this.price,
  });
}
