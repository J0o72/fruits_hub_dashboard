import 'dart:io';

import 'package:fruit_dashboard/features/add_product_screen/data/review_model.dart';
import 'package:fruit_dashboard/features/add_product_screen/domain/entities/product_entity.dart';

class ProductModel {
  final String name;
  final String code;
  final String description;
  final num price;
  final File image;
  final bool isFeatured;
  String? imageUrl;
  final int expirationMonths;
  final bool isOrangic;
  final int numberOfColories;
  final int unitAmount;
  final num avgRating = 0;
  final num ratingCount = 0;
  final List<ReviewModel> reviews;
  final int sellingCount;

  ProductModel({
    required this.name,
    required this.code,
    required this.description,
    required this.image,
    this.imageUrl,
    required this.isFeatured,
    required this.price,
    required this.expirationMonths,
    required this.numberOfColories,
    required this.unitAmount,
    required this.isOrangic,
    required this.reviews,
    this.sellingCount = 0,
  });

  factory ProductModel.fromEntity(ProductEntity productEntity) {
    return ProductModel(
      name: productEntity.name,
      code: productEntity.code,
      description: productEntity.description,
      image: productEntity.image,
      isFeatured: productEntity.isFeatured,
      price: productEntity.price,
      imageUrl: productEntity.imageUrl,
      expirationMonths: productEntity.expirationMonths,
      numberOfColories: productEntity.numberOfColories,
      unitAmount: productEntity.unitAmount,
      isOrangic: productEntity.isOrangic,
      reviews: productEntity.reviews
          .map((e) => ReviewModel.fromEntity(e))
          .toList(),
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
      'expirationMonths': expirationMonths,
      'numberOfColories': numberOfColories,
      'unitAmount': unitAmount,
      'isOrangic': isOrangic,
      'reviews': reviews.map((e) => e.toJson()).toList(),
      'sellingCount': sellingCount,
    };
  }
}
