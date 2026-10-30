import 'package:flutter/widgets.dart';
import 'package:hungry_app/shared/coustom_text.dart';

class CoustomOrderSummary extends StatelessWidget {
  const CoustomOrderSummary({
    super.key,
    required this.text,
    required this.price,
    this.color,
    this.size=25,
  });
  final String text;
  final String price;
  final Color? color;
  final double size;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CoustomText(
          text: text,
          size: size,
          color: color,
          fontWeight: FontWeight.w500,
        ),
        Spacer(),
        CoustomText(
          text: '\$${price}',
          size: size,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}
