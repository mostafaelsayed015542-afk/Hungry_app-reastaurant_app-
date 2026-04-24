import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text,  this.color,  this.weight,  this.fontsize});
  final String text;
  final Color? color;
  final FontWeight? weight;
  final double? fontsize;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.linear(1),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        
        fontSize: fontsize,
        fontWeight: weight,
        color: color,
      ),
    );
  }
}
