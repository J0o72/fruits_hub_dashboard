import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/helper/show_error_dialog.dart';
import 'package:fruit_dashboard/features/add_product_screen/logic/add_product_cubit.dart';
import 'package:fruit_dashboard/features/add_product_screen/logic/add_product_state.dart';

class AddProductBlocListener extends StatelessWidget {
  const AddProductBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddProductCubit, AddProductState>(
      listenWhen: (previous, current) =>
          current is AddProductSucceess || current is AddProductFailure,
      listener: (context, state) {
        if (state is AddProductSucceess) {
          buildBar(context, 'add product success');
        } else if (state is AddProductFailure) {
          buildBar(context, state.errMessage);
        }
      },
      child: const SizedBox.shrink(),
    );
  }
}
