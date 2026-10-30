import 'package:flutter/material.dart';

class SplashImage extends StatelessWidget {
  const SplashImage({super.key, this.hight});
  final double? hight;

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/splash_image/splash_image.png', height: hight);
  }
}
