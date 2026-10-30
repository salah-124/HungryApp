import 'package:flutter/material.dart';
import 'package:hungry_app/root.dart';
import 'package:hungry_app/shared/coustom_text.dart';

class LogInAsAGuest extends StatelessWidget {
  const LogInAsAGuest({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Root()),
      ),
      child: Container(
        padding: EdgeInsets.only(left: 15),
        child: Align(
          alignment: AlignmentGeometry.center,
          child: CoustomText(
            text: 'Login Aa A Geus?',
            size: 25,
            fontWeight: FontWeight.w900,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}
