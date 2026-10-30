import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/OrderHistory/views/order_history.dart';
import 'package:hungry_app/features/Home/views/home_view.dart';
import 'package:hungry_app/features/auth/views/profile_view.dart';
import 'package:hungry_app/features/cart/views/cart_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late List<Widget> screens;
  late PageController controller;
  int currentState = 0;

  @override
  void initState() {
    screens = [HomeView(), CartView(), CheckoutView(), ProfileView()];
    controller = PageController(initialPage: currentState);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: PageView(
          controller: controller,
          children: screens,
          onPageChanged: (value) {
            setState(() {
              currentState = value;
            });
          },
        ),

        bottomNavigationBar: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(40),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey.shade600,

            currentIndex: currentState,
            onTap: (value) {
              setState(() {
                currentState = value;
              });
              controller.jumpToPage(currentState);
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.home),
                label: 'Home',
              ),

              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.cart),
                label: 'Cart',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.local_restaurant_rounded),
                label: 'Checkout',
              ),

              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
