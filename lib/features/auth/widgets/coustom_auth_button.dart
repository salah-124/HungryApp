import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CoustomAuthButton extends StatelessWidget {
  const CoustomAuthButton({
    super.key,
    this.onTap,
    required this.colors,
    required this.text,
    required this.textColor,
    this.onTapCancel,
    this.width=400
  });
  final void Function()? onTap;
  final Color colors;
  final String text;
  final Color textColor;
  final double? width;
  final void Function()? onTapCancel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapCancel: onTapCancel,
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        width: width,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: colors,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight(700),
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
