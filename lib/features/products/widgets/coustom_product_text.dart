import 'package:flutter/cupertino.dart';

class CoustomProductText extends StatelessWidget {
  const CoustomProductText({super.key, required this.text, required this.size, this.color});
  final String text;
  final double size;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: size, fontWeight: FontWeight(700),color:color ),
    );
  }
}
