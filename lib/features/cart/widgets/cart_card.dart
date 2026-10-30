import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/products/widgets/coustom_product_text.dart';
import 'package:hungry_app/shared/coustom_text.dart';

class CartCard extends StatelessWidget {
  const CartCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.image,
    this.onAddTap,
    this.onMinusTap,
    required this.amount,
  });
  final String title, subTitle, image;
  final void Function()? onAddTap;
  final void Function()? onMinusTap;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: SizedBox(
        height: 200,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Image.asset(image, height: 120),
                  Gap(10),
                  CoustomProductText(text: title, size: 22),
                  Gap(5),
                  CoustomText(
                    text: subTitle,
                    color: Colors.black,
                    size: 18,
                    fontWeight: FontWeight.w300,
                  ),
                ],
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: onAddTap,
                          child: CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Icon(
                              CupertinoIcons.add,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Gap(45),
                        SizedBox(
                          width: 45,
                          child: Center(
                            child: CoustomProductText(
                              text: amount.toString(),
                              size: 18,
                            ),
                          ),
                        ),
                        Gap(45),
                        GestureDetector(
                          onTap: onMinusTap,
                          child: CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Icon(
                              CupertinoIcons.minus,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(70),
                  Container(
                    width: 150,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: CoustomText(
                        text: 'Remove',
                        color: Colors.white,
                        size: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
