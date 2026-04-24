import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    required this.rate,
  });
  final String image;
  final String text;
  final String desc;
  final String rate;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(image,width: 120,),
              ),
              CustomText(text: ' ${text}', weight: FontWeight.bold,fontsize: 15,),
              CustomText(text: ' ${desc}'),
              Gap(5),
              Row(
                children: [
                  CustomText(text: ' ⭐ ${rate}'),
                  Spacer(),
                  Icon(CupertinoIcons.heart,color: AppColors().primary,)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
