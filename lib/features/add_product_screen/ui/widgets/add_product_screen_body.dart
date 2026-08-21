import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/theme/text_styles.dart';
import 'package:fruit_dashboard/core/widgets/app_text_button.dart';
import 'package:fruit_dashboard/core/widgets/app_text_form_field.dart';
import 'package:fruit_dashboard/features/add_product_screen/domain/entities/product_entity.dart';
import 'package:fruit_dashboard/features/add_product_screen/domain/entities/review_entity.dart';
import 'package:fruit_dashboard/features/add_product_screen/logic/add_product_cubit.dart';
import 'package:fruit_dashboard/features/add_product_screen/logic/add_product_state.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/add_product_bloc_listener.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/button_loading_widget.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/is_featured_product.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/is_organic_product.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/product_image.dart';

class AddProductScreenBody extends StatefulWidget {
  const AddProductScreenBody({super.key});

  @override
  State<AddProductScreenBody> createState() => _AddProductScreenBodyState();
}

class _AddProductScreenBodyState extends State<AddProductScreenBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  late String name, code, description;
  late num price, expirationMonths, numberOfCalories, unitAmount;
  File? image;
  bool isFeatured = false;
  bool isOrganic = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode: autovalidateMode,
          child: Column(
            children: [
              AppTextFormField(
                hintText: 'Product Name',
                onSaved: (value) {
                  name = value!;
                },
              ),
              SizedBox(height: 16),
              AppTextFormField(
                hintText: 'Product Code',
                onSaved: (value) {
                  code = value;
                },
              ),
              SizedBox(height: 16),
              AppTextFormField(
                hintText: 'Product Price',
                onSaved: (value) {
                  price = num.parse(value);
                },
              ),
              SizedBox(height: 16),
              AppTextFormField(
                hintText: 'Product Describtion',
                maxLines: 5,
                onSaved: (value) {
                  description = value!;
                },
              ),
              SizedBox(height: 16),
              AppTextFormField(
                hintText: 'Expiration Months',
                onSaved: (value) {
                  expirationMonths = num.parse(value);
                },
              ),
              SizedBox(height: 16),
              AppTextFormField(
                hintText: 'Numbers Of Colories',
                onSaved: (value) {
                  numberOfCalories = num.parse(value);
                },
              ),
              SizedBox(height: 16),
              AppTextFormField(
                hintText: 'Unit Amount Per Colories',
                onSaved: (value) {
                  unitAmount = num.parse(value);
                },
              ),
              SizedBox(height: 16),
              ProductImage(
                onFileChanged: (img) {
                  image = img;
                },
              ),
              SizedBox(height: 16),
              IsFeaturedProduct(
                onChanged: (value) {
                  isFeatured = value;
                },
              ),
              SizedBox(height: 16),
              IsOrganicProduct(
                onChanged: (value) {
                  isOrganic = value;
                },
              ),
              SizedBox(height: 16),

              AppTextButton(
                onPressed: () {
                  validateThenAddProduct(context);
                },
                widget:
                    context.watch<AddProductCubit>().state is AddProductLoading
                    ? ButtonLoading()
                    : Text('Add Product', style: TextStyles.font16WhiteBold),
              ),

              AddProductBlocListener(),
            ],
          ),
        ),
      ),
    );
  }

  void validateThenAddProduct(BuildContext context) {
    if (image != null) {
      if (_formKey.currentState!.validate()) {
        _formKey.currentState!.save();

        // code to add product into storage
        ProductEntity productEntity = ProductEntity(
          name: name,
          code: code,
          description: description,
          image: image!,
          isFeatured: isFeatured,
          price: price,
          expirationMonths: expirationMonths.toInt(),
          numberOfColories: numberOfCalories.toInt(),
          unitAmount: unitAmount.toInt(),
          isOrangic: isOrganic,
          reviews: [
            ReviewEntity(
              name: 'Youssef',
              image:
                  'https://i.pinimg.com/474x/86/21/c2/8621c21b80d3f08406da8b0397032c36.jpg',
              ratting: 5,
              date: DateTime.now().toIso8601String(),
              reviewDescription: 'Very Good Product',
            ),
          ],
        );

        context.read<AddProductCubit>().addProduct(productEntity);
      } else {
        autovalidateMode = AutovalidateMode.always;
        setState(() {});
        showMessageError(context, 'Please complete the form');
      }
    } else {
      showMessageError(context, 'Please select an image');
      setState(() {});
    }
  }

  void showMessageError(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
