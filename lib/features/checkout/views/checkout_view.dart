import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/features/checkout/data/checkout_model.dart';
import 'package:restaurant_app/features/checkout/data/checkout_repo.dart';
import 'package:restaurant_app/features/checkout/widgets/success_dialog.dart';
import 'package:restaurant_app/features/checkout/widgets/order_details_widget.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key, required this.totalPrice});
  final String totalPrice;

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  CheckoutRepo checkoutRepo = CheckoutRepo();
  String selectedMethod = 'Cash';
bool isloading =false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Order summry',
                fontsize: 22,
                weight: FontWeight.bold,
              ),
              Gap(10),
              OrderDetailsWidget(
                order: widget.totalPrice,
                taxes: '3.5',
                fees: '40.33',
                total: (double.parse(widget.totalPrice) + 3.5 + 40.33)
                    .toStringAsFixed(2),
              ),
              Gap(70),
              CustomText(
                text: 'Payment Methods',
                fontsize: 22,
                weight: FontWeight.bold,
              ),
              Gap(20),
              // Cash
              ListTile(
                onTap: () => setState(() => selectedMethod = 'Cash'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                tileColor: Color(0xff3C2F2F),
                leading: Image.asset('assets/images/dollar.png'),
                title: CustomText(
                  text: 'Cash on Delivery',
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  value: 'Cash',
                  activeColor: Colors.white,
                  onChanged: (value) => setState(() => selectedMethod = value!),
                  groupValue: selectedMethod,
                ),
              ),
              Gap(20),

              //Visa
              ListTile(
                onTap: () => setState(() => selectedMethod = 'Visa'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                tileColor: Colors.blue.shade900,
                leading: Image.asset(
                  'assets/images/visaa.png',
                  height: 80,
                  width: 80,
                ),
                title: CustomText(text: 'Debit Card', color: Colors.white),
                subtitle: CustomText(
                  text: '**** **** 2345',
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  value: 'Visa',
                  activeColor: Colors.white,
                  onChanged: (value) => setState(() => selectedMethod = value!),
                  groupValue: selectedMethod,
                ),
              ),

              Gap(5),

              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (v) {},
                    activeColor: Color(0xffEF2A39),
                  ),
                  CustomText(text: 'Save card details for future payments'),
                ],
              ),
              Gap(50),
            ],
          ),
        ),
      ),

      bottomSheet: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.grey, blurRadius: 10, offset: Offset(0, 0)),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),

        height: 140,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  CustomText(
                    text: 'Total',
                    fontsize: 20,
                    weight: FontWeight.w400,
                  ),
                  CustomText(
                    text:
                        '\$ ${(double.parse(widget.totalPrice) + 3.5 + 40.33).toStringAsFixed(2)}',
                    fontsize: 30,
                    weight: FontWeight.w400,
                  ),
                ],
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(
                  text: ' Pay Now ',
                  onTap: () {
               
                    showDialog(
                      context: context,
                      builder: (c) {
                        return Dialog(
                          backgroundColor: Colors.transparent,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                            ),
                            height: 350,
                            width: 300,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 25,
                                vertical: 15,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 50,
                                    backgroundColor: AppColors().primary,
                                    child: Icon(
                                      CupertinoIcons.check_mark,
                                      size: 30,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Gap(10),
                                  CustomText(
                                    text: 'Success !',
                                    color: AppColors().primary,
                                    weight: FontWeight.w900,
                                    fontsize: 25,
                                  ),
                                  Gap(15),
                                  CustomText(
                                    text:
                                        'Your payment was successful.\nA receipt for this purchase\nhas been sent to your email.',
                                    color: Colors.grey.shade500,
                                  ),
                                  Gap(15),

                                  CustomButton(
                                    text: 'Close',
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
