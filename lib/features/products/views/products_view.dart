import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/products/widgets/burger_combonent.dart';
import 'package:hungry_app/features/products/widgets/spicey_slider.dart';
import 'package:hungry_app/features/products/widgets/topping_card.dart';
import 'package:hungry_app/shared/total_price.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  double value = .5;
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpiceySlider(
                value: value,
                onChanged: (p0) {
                  setState(() {
                    value = p0;
                  });
                  print(value);
                },
              ),
              Gap(40),

              BurgerCombonent(
                text: 'Topping',
                itemCount: 20,
                child: ToppingCard(
                  iconbackgroundColor: Colors.redAccent,
                  image: 'assets/test/Tomato15.png',
                  name: 'Tomato',
                  onAdd: () {},
                ),
              ),
              Gap(20),
              BurgerCombonent(
                text: 'Side options',
                itemCount: 20,
                child: ToppingCard(
                  iconbackgroundColor: AppColors.primary,
                  image:
                      'assets/test/43a16a85775762f88c6fade20ca2c182a5443287.png',
                  name: 'Fries',
                  onAdd: () {},
                ),
              ),
              Gap(28),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        height: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 15,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: TotalPrice(price: 26.9, buttonText: 'Add To Craft'),
      ),
    );
  }
}
