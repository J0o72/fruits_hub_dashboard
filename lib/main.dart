import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/routing/app_router.dart';
import 'package:fruit_dashboard/firebase_options.dart';
import 'package:fruit_dashboard/fruits_hub_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(FruitsHubDashboardApp(appRouter: AppRouter()));
}
