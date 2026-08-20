import 'package:flutter/material.dart';
import 'package:fruit_dashboard/features/add_product_screen/ui/widgets/custom_check_box.dart';

class IsOrganicProduct extends StatefulWidget {
  const IsOrganicProduct({super.key, required this.onChanged});

  final ValueChanged<bool> onChanged;

  @override
  State<IsOrganicProduct> createState() => _IsOrganicProductState();
}

class _IsOrganicProductState extends State<IsOrganicProduct> {
  bool isOrganicProduct = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCheckBox(
          isChecked: isOrganicProduct,
          onChecked: (bool value) {
            isOrganicProduct = value;
            widget.onChanged(value);
            setState(() {});
          },
        ),
        SizedBox(width: 8),
        Text("is Organic Item?"),
      ],
    );
  }
}
