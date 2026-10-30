import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:hungry_app/features/products/widgets/coustom_product_text.dart';

class ReOrder extends StatelessWidget {
  const ReOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
      child: Column(
        children: [
          Card(
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/test/cart test.png',
                      height: 150,
                      width: 150,
                    ),
                    Spacer(),
                    Column(
                      children: [
                        Gap(20),
                        CoustomProductText(text: 'Hamburger ', size: 20),
                        Gap(20),
                        CoustomProductText(text: 'Amount : X5 ', size: 20),
                        Gap(20),
                        CoustomProductText(text: 'price : 67.9 ', size: 20),
                        Gap(20),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CoustomAuthButton(
                    colors: AppColors.primary,
                    text: 'Re-Order',
                    textColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
