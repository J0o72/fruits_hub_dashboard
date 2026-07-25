import 'package:flutter/material.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/custom_check_box.dart';

class IsFeaturedProduct extends StatefulWidget {
  const IsFeaturedProduct({super.key, required this.onChanged});

  final ValueChanged<bool> onChanged;

  @override
  State<IsFeaturedProduct> createState() => _IsFeaturedProductState();
}

class _IsFeaturedProductState extends State<IsFeaturedProduct> {
  bool isFeaturedProduct = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCheckBox(
          isFeaturedProduct: isFeaturedProduct,
          onChecked: (bool value) {
            isFeaturedProduct = value;
            widget.onChanged(value);
            setState(() {});
          },
        ),
        SizedBox(width: 8),
        Text("is Featured Item?"),
      ],
    );
  }
}
