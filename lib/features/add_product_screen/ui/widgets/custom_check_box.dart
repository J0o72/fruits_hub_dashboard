import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/theme/app_colors.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({
    super.key,
    required this.isFeaturedProduct,
    required this.onChecked,
  });

  final bool isFeaturedProduct;
  final ValueChanged<bool> onChecked;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChecked(!isFeaturedProduct);
      },
      child: AnimatedContainer(
        width: 20,
        height: 20,
        duration: const Duration(milliseconds: 100),
        decoration: ShapeDecoration(
          color: isFeaturedProduct ? AppColors.mainGreen : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(6),
            side: BorderSide(
              width: 1.5,
              color: isFeaturedProduct
                  ? Colors.transparent
                  : AppColors.lightGray,
            ),
          ),
        ),

        child: isFeaturedProduct
            ? Icon(Icons.check, color: Colors.white, size: 16)
            : SizedBox.shrink(),
      ),
    );
  }
}
