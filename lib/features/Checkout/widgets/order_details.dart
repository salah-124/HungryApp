import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/features/Checkout/widgets/coustom_order_summary.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({
    super.key,
    required this.orderPriced,
    required this.taxes,
    required this.delivery,
    required this.total,
  });
  final String orderPriced, taxes, delivery, total;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        
        Gap(15),
        CoustomOrderSummary(
          text: 'Taxes',
          price: taxes.toString(),
          color: Color(0xff7D7D7D),
        ),
        Gap(15),
        CoustomOrderSummary(
          text: 'Delivery fees',
          price: delivery.toString(),
          color: Color(0xff7D7D7D),
        ),
        Gap(15),
        Divider(),
        Gap(15),
        CoustomOrderSummary(
          text: 'Total:',
          price: total.toString(),
          color: Colors.black,
        ),

        Gap(15),
        CoustomOrderSummary(
          text: 'Estimated delivery time:',
          price: '15 - 30 mins',
          color: Colors.black,
          size: 19,
        ),
        Gap(15),
        Divider(indent: 50, endIndent: 50),
      ],
    );
  }
}
