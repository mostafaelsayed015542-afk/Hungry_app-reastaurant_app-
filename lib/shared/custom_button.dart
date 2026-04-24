import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/shared/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, this.onTap, required this.text, this.color, this.height, this.textcolor, this.width, this.radius});
  final void Function()? onTap;
  final String text;
  final Color? color;
  final double? height;
  final double? width;
  final Color? textcolor; 
  final double? radius;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height:height?? 50,
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white
          ),
          color: color ?? AppColors().primary,
          borderRadius: BorderRadius.circular(radius??15),
        ),
        child: Center(
          child: CustomText(text: text, color:textcolor?? Colors.white,weight: FontWeight.bold,),
        ),
      ),
    );
  }
}
