import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
                    children: [
                      Column(
                        children: [
                          SvgPicture.asset(
                            'assets/images/Hungry_.svg',
                            color: AppColors().primary,
                          ),
                          CustomText(text: 'Hello, Rich Sonic'),
                        ],
                      ),
                      Spacer(),
                      CircleAvatar(
                        radius: 30,
                        child: Icon(CupertinoIcons.person,color: Colors.white,),
                        backgroundColor: AppColors().primary,),
                    ],
                  );
  }
}