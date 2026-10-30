import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/shared/hungray_logo.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            HungrayLogo(color: AppColors.primary),
            Spacer(),
            CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.primary,
              child: Icon(CupertinoIcons.profile_circled, color: Colors.white),
            ),
          ],
        ),
        Text(
          'Hello, Rich Sonic',
          style: TextStyle(fontSize: 20, color: Color(0xff6A6A6A)),
        ),
      ],
    );
  }
}
