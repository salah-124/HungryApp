import 'package:flutter/cupertino.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/features/products/widgets/coustom_product_text.dart';

class BurgerCombonent extends StatelessWidget {
  const BurgerCombonent({
    super.key,
    required this.text,
    required this.itemCount,
    required this.child,
  });
  final String text;
  final int itemCount;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoustomProductText(text: text, size: 24),
        Gap(20),
        SizedBox(
          height: 105,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: itemCount,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: child,
              );
            },
          ),
        ),
      ],
    );
  }
}
