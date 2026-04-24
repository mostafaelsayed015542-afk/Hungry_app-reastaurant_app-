import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/features/checkout/data/checkout_model.dart';
import 'package:restaurant_app/features/checkout/data/checkout_repo.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OrderHistoryView extends StatefulWidget {
  const OrderHistoryView({super.key});

  @override
  State<OrderHistoryView> createState() => _OrderHistoryViewState();
}

class _OrderHistoryViewState extends State<OrderHistoryView> {
  bool isloading = false;
  final CheckoutRepo checkoutRepo = CheckoutRepo();
  getCheckoutRequest? getCartRequest;
  Future<void> getOrder() async {
    final res = await checkoutRepo.getOrder();
    setState(() {
      getCartRequest = res;
    });
  }

  @override
  void initState() {
    getOrder();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: getCartRequest==null,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
          child: ListView.builder(
            padding: EdgeInsets.only(top: 100, bottom: 120),
            itemCount: getCartRequest?.data.length,
            itemBuilder: (context, index) {
              final item = getCartRequest?.data[index];
              if (item == null) {
                return CupertinoActivityIndicator(color: AppColors().primary);
              }
              return Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.network(item!.productimage, height: 150),
                          Flexible(
                            child: Column(
                              children: [
                                CustomText(
                                  text: item.status,
                                  weight: FontWeight.bold,
                                  fontsize: 15,
                                ),
                                CustomText(
                                  text: 'history : ${item.createdat}',
                                  fontsize: 12,
                                  weight: FontWeight.w400,
                                ),
                                CustomText(
                                  text: 'Price : ${item.totalprice} \$',
                                  fontsize: 12,
                                  weight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(20),
                      CustomButton(
                        text: 'Order Again',
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
