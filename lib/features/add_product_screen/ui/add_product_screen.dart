import 'package:flutter/material.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/add_product_screen_body.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: AddProductScreenBody()));
  }
}
