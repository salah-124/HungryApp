import 'package:flutter/material.dart';
import 'package:hungry_app/features/Checkout/views/check_out_view.dart';
import 'package:hungry_app/features/cart/widgets/cart_card.dart';
import 'package:hungry_app/shared/total_price.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final int itemCount = 10;
  late List<int> quentites;

  @override
  void initState() {
    super.initState();

    quentites = List.generate(itemCount, (_) => 1);
  }

  void _add(int index) {
    setState(() {
      print('ADD $index');
      quentites[index]++;
    });
  }

  void _min(int index) {
    setState(() {
      quentites[index]--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 80,
                left: 15,
                right: 15,
                bottom: 10,
              ),
              child: Column(
                children: List.generate(4, (index) {
                  return CartCard(
                    title: 'Hamburger ',
                    subTitle: 'Veggie Burger',
                    image: 'assets/test/cart test.png',
                    amount: quentites[index],
                    onAddTap: () => _add(index),
                    onMinusTap: () => _min(index),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        height: 129,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 15,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 15),
          child: TotalPrice(
            price: 262.92,
            buttonText: 'CheckOut',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CheckOut()),
              );
            },
          ),
        ),
      ),
    );
  }
}
