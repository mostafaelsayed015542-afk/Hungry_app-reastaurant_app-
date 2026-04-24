import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/shared/custom_text.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({super.key, required this.onchanged, required this.value, required this.ProductImage});
  final ValueChanged<double> onchanged;
  final double value;
  final String ProductImage;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(ProductImage, height: 240),
        Gap(15),
        Column(
          children: [
            Slider(
              activeColor: AppColors().primary,
              inactiveColor: Colors.grey.shade300,
              min: 0,
              max: 1,
              value: value,
              onChanged: onchanged,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: '🥶'),
                  Gap(100),
                  CustomText(text: '🌶️'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
