import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_dashboard/core/routing/app_router.dart';
import 'package:fruit_dashboard/core/routing/routes.dart';

class FruitsHubDashboardApp extends StatelessWidget {
  const FruitsHubDashboardApp({super.key, required this.appRouter});

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: MaterialApp(
        title: 'Fruits Hub Dashboard App',
        initialRoute: Routes.addProductScreen,
        onGenerateRoute: appRouter.generateRoute,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
