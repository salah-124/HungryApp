import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/Checkout/widgets/order_details.dart';
import 'package:hungry_app/features/Checkout/widgets/show_dailog_text.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:hungry_app/shared/coustom_text.dart';
import 'package:hungry_app/shared/total_price.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({super.key});

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  String selectedIndex = 'cash';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, size: 35, color: AppColors.primary),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CoustomText(
              text: 'Order summary',
              size: 25,
              fontWeight: FontWeight.w700,
            ),
            Gap(15),
            OrderDetails(
              orderPriced: '16.48',
              taxes: '1.5',
              delivery: '29.9',
              total: '18.19',
            ),
            Gap(30),
            CoustomText(
              text: 'Payment methods',
              size: 25,
              fontWeight: FontWeight.w800,
            ),
            Gap(15),
            RadioGroup<String>(
              groupValue: selectedIndex,
              onChanged: (value) {
                setState(() {
                  selectedIndex = value!;
                });
              },
              child: Column(
                children: [
                  ListTile(
                    onTap: () => setState(() => selectedIndex = 'cash'),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    tileColor: Color(0xff3C2F2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    title: CoustomText(
                      text: 'Cash on Delivery',
                      color: Colors.white,
                      size: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    leading: Image.asset('assets/icons/cash.png', height: 80),
                    trailing: Radio<String>(
                      value: 'cash',
                      activeColor: Colors.white,
                    ),
                  ),

                  Gap(15),

                  ListTile(
                    onTap: () => setState(() => selectedIndex = 'card'),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),
                    tileColor: Colors.amberAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    title: CoustomText(
                      text: 'Debit card',
                      color: Colors.white,
                      size: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    subtitle: CoustomText(
                      text: '3566 **** **** 0505',
                      color: Colors.white,
                      size: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    leading: Image.asset('assets/logo/visa.png', height: 80),
                    trailing: Radio<String>(
                      value: 'card',
                      activeColor: Colors.white,
                    ),
                  ),
                  Gap(5),
                  Row(
                    children: [
                      Checkbox(
                        activeColor: Color(0xffEF2A39),
                        value: true,
                        onChanged: (value) {},
                      ),
                      CoustomText(
                        size: 14,
                        fontWeight: FontWeight.w600,
                        text: 'Save card details for future payments',

                        color: Color(0xff7D7D7D),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomSheet: Container(
        height: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 15,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 15),
          child: TotalPrice(
            price: 262.92,
            buttonText: 'Pay Now',
            onTap: () {
              showDialog(
                context: context,
                builder: (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 170,
                      horizontal: 30,
                    ),
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Gap(40),
                          CircleAvatar(
                            backgroundColor: AppColors.primary,
                            radius: 60,
                            child: Icon(
                              CupertinoIcons.check_mark,
                              color: Colors.white,
                              size: 50,
                            ),
                          ),
                          Gap(20),
                          CoustomText(
                            text: 'Success',
                            size: 40,
                            fontWeight: FontWeight.w900,
                            color: AppColors.primary,
                          ),
                          Gap(40),
                          ShowDailogText(),
                          Gap(100),
                          CoustomAuthButton(
                            colors: AppColors.primary,
                            text: 'Go Back',
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
