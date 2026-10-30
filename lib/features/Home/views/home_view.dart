import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/features/Home/data/product_model.dart';
import 'package:hungry_app/features/Home/data/product_repo.dart';
import 'package:hungry_app/features/Home/widgets/food_card.dart';
import 'package:hungry_app/features/Home/widgets/home_app_bar.dart';
import 'package:hungry_app/features/Home/widgets/home_category.dart';
import 'package:hungry_app/features/Home/widgets/home_view_search_bar.dart';
import 'package:hungry_app/features/products/views/products_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List category = ["All", "Combos", "Sliders", "Classic"];
  int categoryState = 0;
  //// Api Data
  List<ProductModel>? products;
  ProductRepo productRepo = ProductRepo();
  Future<void> getProducts() async {
    final res = await productRepo.getProducts();
    setState(() {
      products = res;
    });
  }

  @override
  void initState() {
    getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              elevation: 0,
              pinned: true,
              floating: false,
              automaticallyImplyLeading: false,
              toolbarHeight: 180,
              flexibleSpace: Padding(
                padding: EdgeInsets.only(top: 60, right: 15, left: 15),
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [HomeAppBar(), Gap(20), HomeViewSearchBar()],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(category.length, (index) {
                          return HomeCategory(
                            onTap: () {
                              setState(() {
                                categoryState = index;
                              });
                            },
                            text: category[index],
                            color: categoryState == index
                                ? AppColors.primary
                                : Colors.grey.shade400,
                            textColor: categoryState == index
                                ? Colors.white
                                : Colors.black,
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProductsView()),
                      );
                    },
                    child: FoodCard(
                      image: 'assets/test/cart test.png',
                      title: 'Chesse Burger',
                      subTitle: 'Doubel Burger',
                      rating: '4.7',
                    ),
                  );
                }, childCount: 16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 4,
                  childAspectRatio: .85,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
