import 'package:fruit_dashboard/core/repos/image_repo/image_repo.dart';
import 'package:fruit_dashboard/core/repos/image_repo/image_repo_impl.dart';
import 'package:fruit_dashboard/core/repos/product_repos/product_repo.dart';
import 'package:fruit_dashboard/core/repos/product_repos/product_repo_impl.dart';
import 'package:fruit_dashboard/core/services/database_service.dart';
import 'package:fruit_dashboard/core/services/firestore_service.dart';
import 'package:fruit_dashboard/core/services/storage_service.dart';
import 'package:fruit_dashboard/core/services/supabase_storage_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupGetit() {
  getIt.registerSingleton<StoarageService>(SupabaseStorageService());
  getIt.registerSingleton<DataBaseService>(FirestoreService());

  getIt.registerSingleton<ImageRepo>(
    ImageRepoImpl(getIt.get<StoarageService>()),
  );

  getIt.registerSingleton<ProductRepo>(
    ProductRepoImpl(getIt.get<DataBaseService>()),
  );
}
