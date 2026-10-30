import 'package:flutter/material.dart';

class profileBottom extends StatelessWidget {
  const profileBottom({
    super.key,
    this.color,
    required this.child,
    this.border, this.onTap,
  });
  final Color? color;
  final Widget child;
  final BoxBorder? border;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: 80,
              width: 160,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(16),
                border: border,
              ),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
