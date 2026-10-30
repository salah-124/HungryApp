import 'package:flutter/widgets.dart';

class HomeCategory extends StatelessWidget {
  const HomeCategory({
    super.key,
    required this.text,
    required this.color,
    required this.textColor,
    this.onTap,
  });
  final String text;
  final Color color;
  final Color textColor;
 final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(fontWeight: FontWeight(700), color: textColor),
        ),
      ),
    );
  }
}
