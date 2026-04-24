import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/features/home/data/product_model.dart';
import 'package:restaurant_app/features/home/data/product_repo.dart';
import 'package:restaurant_app/features/home/widgets/card_item.dart';
import 'package:restaurant_app/features/home/widgets/food_category.dart';
import 'package:restaurant_app/features/home/widgets/search_field.dart';
import 'package:restaurant_app/features/home/widgets/user_header.dart';
import 'package:restaurant_app/features/product/views/product_detals_views.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<String> category = ['All', 'Combo', 'Sliders', 'Class'];

  int selectedIndex = 0;
  ProductRepo productRepo = ProductRepo();
  List<ProductModel>? products;
  List<ProductModel>? allProducts;
  TextEditingController controller = TextEditingController();
  Future<void> getProduct() async {
    final user = await productRepo.getProduct();
    if (!mounted) return;
    setState(() {
      allProducts = user;
      products = user;
    });
  }

  @override
  void initState() {
    getProduct();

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
              toolbarHeight: 190,
              floating: false,
              scrolledUnderElevation: 0,
              pinned: true,
              elevation: 0,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              flexibleSpace: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    Gap(75),
                    UserHeader(),
                    Gap(25),
                    SearchField(
                      onChanged: (v) {
                        final query = v.toLowerCase();
                        setState(() {
                           if (query.isEmpty) {
                           products = allProducts;
                           } else {
                           products = allProducts!.where((p) =>p.name.toLowerCase().contains(query)) .toList();
      }
                        });
                      },
                      controller: controller,
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    Gap(20),
                    FoodCategory(
                      category: category,
                      selectedIndex: selectedIndex,
                    ),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: EdgeInsetsGeometry.zero,
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  childCount: products?.length,
                  (context, index) {
                    final product = products?[index];
                    if (product == null) {
                      return CupertinoActivityIndicator();
                    }
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (e) {
                              return ProductDetalsViews(
                                ProductImage: product.image,
                                ProductId: product.id,
                                Productprice: product.price,
                              );
                            },
                          ),
                        );
                      },
                      child: CardItem(
                        text: product.name,
                        image: product.image,
                        desc: product.price,
                        rate: product.rating,
                      ),
                    );
                  },
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .8,
                  crossAxisSpacing: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
