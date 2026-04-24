import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/shared/custom_text.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({
    super.key,
    required this.order,
    required this.taxes,
    required this.fees,
    required this.total,
  });
  final String order, taxes, fees, total;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        checkout('order', '${order} \$', false, false),
        Gap(10),
        checkout('Taxes', '${taxes}  \$', false, false),
        Gap(10),
        checkout('Delivery fees', '${fees}  \$', false, false),
        Gap(10),
        Divider(),
        Gap(10),
        checkout('Total', '${total}  \$', true, false),
        Gap(10),
        checkout('Estimated Dlivery Time :', ' 15 : 30 mins', true, true),
      ],
    );
  }
}

Widget checkout(title, price, isbold, issmall) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CustomText(
        text: title,
        fontsize: issmall ? 15 : 18,
        weight: isbold ? FontWeight.bold : FontWeight.w500,
        color: isbold ? Colors.black : Colors.grey.shade600,
      ),
      CustomText(
        text: price,
        fontsize: issmall ? 15 : 18,
        weight: isbold ? FontWeight.bold : FontWeight.w500,
        color: isbold ? Colors.black : Colors.grey.shade600,
      ),
    ],
  );
}
