import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/features/cart/widgets/cart_item.dart';
import 'package:restaurant_app/features/checkout/data/checkout_repo.dart';
import 'package:restaurant_app/features/checkout/views/checkout_view.dart';
import 'package:restaurant_app/features/product/data/cart_model.dart';
import 'package:restaurant_app/features/product/data/cart_repo.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  CheckoutRepo checkoutRepo = CheckoutRepo();
  late List<int> quantities;
  CartRepo cartRepo = CartRepo();
  RequestModel? requestModel;
  GetCartRequest? getCartRequest;
  bool isloading = false;
  bool isloadingremove = false;

  Future<void> getcart() async {
    try {
      if (!mounted) return;
      setState(() => isloading = true);
      final res = await cartRepo.getCart();
      if (!mounted) return;
      final itemcount = res?.cartData.items.length ?? 0;
      setState(() {
        getCartRequest = res;
        quantities = List.generate(itemcount, (_) => 1);
        isloading = false;
      });
    } catch (e) {
      setState(() => isloading = false);
      if (!mounted) return;
      throw ApiError(messages: e.toString());
    }
  }

  Future<void> removeCart(int id) async {
    try {
      await cartRepo.removeCart(id);
      getcart();
    } catch (e) {}
  }

  @override
  void initState() {
    getcart();

    super.initState();
  }

  void onAdd(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  void onMin(int index) {
    setState(() {
      if (quantities[index] > 1) quantities[index]--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: getCartRequest == null,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
          child: isloading
              ? Center(child: CupertinoActivityIndicator())
              : ListView.builder(
                  padding: EdgeInsets.only(top: 100, bottom: 120),
                  itemCount: getCartRequest?.cartData.items.length,
                  itemBuilder: (context, index) {
                    final item = getCartRequest?.cartData.items[index];
                    if (item == null) {
                      return CupertinoActivityIndicator(
                        color: AppColors().primary,
                      );
                    }
                    return CartItem(
                      image: item!.image,
                      text: item.name,
                      desc: 'spicy : ${item.spicy}',
                      number: quantities[index],
                      onAdd: () => onAdd(index),
                      onMin: () => onMin(index),
                      onRemove: () => removeCart(item.itemId),
                    );
                  },
                ),
        ),
        bottomSheet: Container(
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

          height: 100,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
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
                      text: '\$ ${getCartRequest?.cartData.totalPrice}',
                      fontsize: 30,
                      weight: FontWeight.w400,
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomButton(
                    text: ' check out ',
                    onTap: () {
                      
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (e) {
                            return CheckoutView(
                              totalPrice: getCartRequest?.cartData.totalPrice ??'0.0',
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



    