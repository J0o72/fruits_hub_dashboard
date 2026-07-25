import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/routing/routes.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/add_product_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.addProductScreen:
        return MaterialPageRoute(builder: (_) => AddProductScreen());

      default:
        return null;
    }
  }
}
