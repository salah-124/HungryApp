

import 'package:flutter/material.dart';
import 'package:hungry_app/shared/coustom_text.dart';

class ShowDailogText extends StatelessWidget {
  const ShowDailogText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CoustomText(
          text: 'Your payment was successful.',
          size: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xff7D7D7D),
        ),
        CoustomText(
          text: ' A receipt for this purchase has',
          size: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xff7D7D7D),
        ),
        CoustomText(
          text: 'been sent to your email. ',
          size: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xff7D7D7D),
        ),
      ],
    );
  }
}
