import 'package:flutter/material.dart';
import 'package:hungry_app/features/OrderHistory/widgets/re-order.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key});

  get quentites => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(4, (index) {
            return ReOrder();
          }),
        ),
      ),
    );
  }
}
