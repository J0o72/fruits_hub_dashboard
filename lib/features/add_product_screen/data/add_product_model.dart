import 'dart:io';

import 'package:fruit_dashboard/features/add_product_screen/domain/entities/product_entity.dart';

class ProductModel {
  final String name;
  final String code;
  final String description;
  final num price;
  final File image;
  final bool isFeatured;
  String? imageUrl;

  ProductModel({
    required this.name,
    required this.code,
    required this.description,
    required this.image,
    this.imageUrl,
    required this.isFeatured,
    required this.price,
  });

  factory ProductModel.fromEntity(ProductEntity productEntity) {
    return ProductModel(
      name: productEntity.name,
      code: productEntity.code,
      description: productEntity.description,
      image: productEntity.image,
      isFeatured: productEntity.isFeatured,
      price: productEntity.price,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'name': name,
      'code': code,
      'description': description,
      'price': price,
      'isFeatured': isFeatured,
      'imageUrl': imageUrl,
    };
  }
}
