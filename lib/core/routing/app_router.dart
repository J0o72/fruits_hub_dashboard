import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/repos/image_repo/image_repo.dart';
import 'package:fruit_dashboard/core/repos/product_repos/product_repo.dart';
import 'package:fruit_dashboard/core/routing/routes.dart';
import 'package:fruit_dashboard/core/services/get_it.dart';
import 'package:fruit_dashboard/features/add_product_screen/logic/add_product_cubit.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/add_product_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.addProductScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AddProductCubit(
              getIt.get<ImageRepo>(),
              getIt.get<ProductRepo>(),
            ),
            child: AddProductScreen(),
          ),
        );

      default:
        return null;
    }
  }
}
