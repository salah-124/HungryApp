import 'package:flutter/material.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/products/widgets/coustom_product_text.dart';

class TotalPrice extends StatelessWidget {
  const TotalPrice({super.key, required this.price, required this.buttonText, this.onTap});
  final double price;
  final String buttonText;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoustomProductText(text: 'Total', size: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CoustomProductText(text: '${price.toString()}\$', size: 32),

            GestureDetector(
onTap: onTap,

              
              child: Container(
                width: 150,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: CoustomProductText(
                    text: buttonText,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
