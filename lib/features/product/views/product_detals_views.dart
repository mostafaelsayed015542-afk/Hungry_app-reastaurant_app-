import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/features/home/data/product_repo.dart';
import 'package:restaurant_app/features/home/data/topping_model.dart';
import 'package:restaurant_app/features/product/data/cart_model.dart';
import 'package:restaurant_app/features/product/data/cart_repo.dart';
import 'package:restaurant_app/features/product/widgets/spicy_slider.dart';
import 'package:restaurant_app/features/product/widgets/topping_card.dart';
import 'package:restaurant_app/shared/cusatom_snackbar.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductDetalsViews extends StatefulWidget {
  ProductDetalsViews({
    super.key,
    required this.ProductImage,
    required this.ProductId,
    required this.Productprice,
  });
  String ProductImage;
  int ProductId;
  String Productprice;
  @override
  State<ProductDetalsViews> createState() => _ProductDetalsViewsState();
}

class _ProductDetalsViewsState extends State<ProductDetalsViews> {
  double value = 0.5;
  ProductRepo productRepo = ProductRepo();
  List<ToppingModel>? toppings;
  List<int> selectedOptionIndex = [];
  List<int> selectedToppingIndex = [];
  bool isloading = false;

  Future<void> getTopping() async {
    final user = await productRepo.getTopping();
    if (!mounted) return;
    setState(() {
      toppings = user;
    });
  }

  List<ToppingModel>? options;
  Future<void> getOptions() async {
    final user = await productRepo.getOptions();
    if (!mounted) return;
    setState(() {
      options = user;
    });
  }

  CartRepo cartRepo = CartRepo();
  @override
  void initState() {
    getTopping();
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: widget.ProductImage.isEmpty,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SpicySlider(
                  ProductImage: widget.ProductImage,
                  value: value,
                  onchanged: (v) {
                    setState(() {
                      value = v;
                    });
                  },
                ),
                Gap(20),
                CustomText(
                  text: 'Toppings',
                  weight: FontWeight.bold,
                  fontsize: 20,
                ),
                Gap(15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(toppings?.length ?? 4, (index) {
                      final topping = toppings?[index];
                      if (topping == null) {
                        return CupertinoActivityIndicator();
                      }
                      final id = topping.id;
                      final isSelected = selectedToppingIndex.contains(id);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ToppingCard(
                          icon: isSelected ? CupertinoIcons.minus : Icons.add,
                          label: topping.name,
                          imagePath: topping.image,
                          onAdd: () {
                            setState(() => isSelected != isSelected);
                            if (selectedToppingIndex.contains(id)) {
                              selectedToppingIndex.remove(id);
                            } else {
                              selectedToppingIndex.add(id);
                            }
                          },
                        ),
                      );
                    }),
                  ),
                ),
                Gap(20),
                CustomText(
                  text: 'Side Options',
                  weight: FontWeight.bold,
                  fontsize: 20,
                ),
                Gap(15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(options?.length ?? 4, (index) {
                      final option = options?[index];
                      if (option == null) {
                        return CupertinoActivityIndicator();
                      }
                      final id = option.id;
                      final isSelected = selectedOptionIndex.contains(id);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ToppingCard(
                          icon: isSelected ? CupertinoIcons.minus : Icons.add,
                          label: option.name,
                          imagePath: option.image,
                          onAdd: () {
                            setState(() => isSelected != isSelected);
                            if (selectedOptionIndex.contains(id)) {
                              selectedOptionIndex.remove(id);
                            } else {
                              selectedOptionIndex.add(id);
                            }
                          },
                        ),
                      );
                    }),
                  ),
                ),

                Gap(150),
              ],
            ),
          ),
        ),

        bottomSheet: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.grey,
                offset: Offset(0, 0),
              ),
            ],
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          height: 105,
          child: Row(
            children: [
              Column(
                children: [
                  CustomText(
                    text: 'Total',
                    fontsize: 20,
                    weight: FontWeight.w400,
                  ),
                  CustomText(
                    text: '\$ ${widget.Productprice}',
                    fontsize: 30,
                    weight: FontWeight.w400,
                  ),
                ],
              ),
              Spacer(),
              isloading
                  ? CupertinoActivityIndicator(color: AppColors().primary)
                  : CustomButton(
                      text: ' Add To Cart ',
                      onTap: () async {
                        try {
                          setState(() => isloading = true);
                          final cartitem = CartModel(
                            productid: widget.ProductId,
                            quantity: 1,
                            spicy: value,
                            toppings: selectedToppingIndex,
                            sideOptions: selectedOptionIndex,
                          );
                          await cartRepo.addToCart(
                            RequestModel(items: [cartitem]),
                          );
                          setState(() => isloading = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Added Successfully')),
                          );
                        } catch (e) {
                          setState(() => isloading = false);
                          throw ApiError(messages: e.toString());
                        }
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
