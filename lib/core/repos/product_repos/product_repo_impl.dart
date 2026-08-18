import 'package:dartz/dartz.dart';
import 'package:fruit_dashboard/core/errors/failure.dart';
import 'package:fruit_dashboard/core/repos/product_repos/product_repo.dart';
import 'package:fruit_dashboard/core/services/database_service.dart';
import 'package:fruit_dashboard/features/add_product_screen/data/add_product_model.dart';
import 'package:fruit_dashboard/features/add_product_screen/domain/entities/product_entity.dart';

class ProductRepoImpl implements ProductRepo {
  final DataBaseService databaseService;

  ProductRepoImpl(this.databaseService);

  @override
  Future<Either<Failure, void>> addProduct(ProductEntity productEntity) async {
    try {
      await databaseService.addData(
        path: 'products',
        data: ProductModel.fromEntity(productEntity).toJson(),
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to add product'));
    }
  }
}
