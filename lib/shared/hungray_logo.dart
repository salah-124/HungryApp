import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HungrayLogo extends StatelessWidget {
  const HungrayLogo({super.key, this.color});
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return  SvgPicture.asset('assets/logo/Hungry_Logo.svg', color: color);
  }
}
