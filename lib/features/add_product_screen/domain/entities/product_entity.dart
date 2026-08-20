import 'dart:io';

import 'package:fruit_dashboard/features/add_product_screen/domain/entities/review_entity.dart';

class ProductEntity {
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
  final List<ReviewEntity> reviews;

  ProductEntity({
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
    this.isOrangic = false,
    required this.reviews,
  });
}
