import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';

class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.rating,
  });
  final String image, title, subTitle, rating;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Image.asset(image, height: 150, width: 150)),
          Gap(4),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight(800), fontSize: 15),
                ),
                Gap(4),
                Text(
                  subTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight(400), fontSize: 12),
                ),
                Gap(4),
                Row(
                  children: [
                    Text('⭐ $rating'),
                    Spacer(),
                    Icon(CupertinoIcons.heart_fill, color: AppColors.primary),
                    Gap(4),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
