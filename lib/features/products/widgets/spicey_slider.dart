import 'package:flutter/material.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/products/widgets/coustom_product_text.dart';

class SpiceySlider extends StatelessWidget {
  const SpiceySlider({super.key, required this.value, required this.onChanged});
  final double value;
  final void Function(double) onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/product/product_image.png', height: 280),
        Spacer(),
        Column(
          children: [
            CoustomProductText(
              size: 16,
              text:
                  'Customize Your Burger\n to Your Tastes.\n Ultimate Experience',
            ),

            Slider(
              value: value,
              max: 1,
              min: 0,
              onChanged: onChanged,
              activeColor: AppColors.primary,
              inactiveColor: Colors.grey.shade500,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CoustomProductText(size: 16, text: '🥶'),
                SizedBox(width: 110),
                CoustomProductText(size: 16, text: '🌶️'),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
