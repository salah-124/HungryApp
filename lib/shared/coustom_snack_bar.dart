import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/shared/coustom_text.dart';

SnackBar coustomSnackBar(String errorMessage) {
  return SnackBar(
    elevation: 20,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    margin: EdgeInsets.only(bottom: 20, right: 20, left: 20),
    behavior: SnackBarBehavior.floating,
    backgroundColor: Colors.redAccent.shade700,
    content: Row(
      children: [
        Icon(CupertinoIcons.info, color: Colors.white),
        Gap(20),
        CoustomText(
          text: errorMessage,
          size: 18,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ],
    ),
  );
}
