import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/repos/image_repo/image_repo.dart';
import 'package:fruit_dashboard/core/repos/product_repos/product_repo.dart';
import 'package:fruit_dashboard/features/add_product_screen/domain/entities/product_entity.dart';
import 'package:fruit_dashboard/features/add_product_screen/logic/add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this.imageRepo, this.productRepo)
    : super(AddProductInitial());

  final ImageRepo imageRepo;
  final ProductRepo productRepo;

  Future<void> addProduct(ProductEntity productEntity) async {
    emit(AddProductLoading());

    var result = await imageRepo.uploadImage(productEntity.image);

    result.fold(
      (f) {
        emit(AddProductFailure('Add Product Failed'));
      },
      (url) async {
        productEntity.imageUrl = url;
        var res = await productRepo.addProduct(productEntity);

        res.fold(
          (f) {
            emit(AddProductFailure('Add Product Failed'));
          },
          (s) {
            emit(AddProductSucceess());
          },
        );
      },
    );
  }
}
