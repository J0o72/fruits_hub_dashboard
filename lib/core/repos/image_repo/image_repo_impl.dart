import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:fruit_dashboard/core/errors/failure.dart';
import 'package:fruit_dashboard/core/repos/image_repo/image_repo.dart';
import 'package:fruit_dashboard/core/services/storage_service.dart';

class ImageRepoImpl implements ImageRepo {
  final StoarageService storageService;

  ImageRepoImpl(this.storageService);
  @override
  Future<Either<Failure, String>> uploadImage(File image) async {
    try {
      String url = await storageService.uploadFile(image, 'fruits_images');
      return Right(url);
    } catch (e) {
      return Left(ServerFailure('$e'));
    }
  }
}
