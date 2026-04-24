import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/shared/custom_text.dart' show CustomText;

SnackBar customsnachbar(errormsg) {
  return SnackBar(
          elevation: 10,
          padding: EdgeInsets.all(10),
          backgroundColor: Colors.red.shade700,
          margin: EdgeInsets.only(bottom: 30,right: 20,left: 20),
          behavior: SnackBarBehavior.floating,
          content: Row(
            children: [
              Icon(CupertinoIcons.info,color: Colors.white,),
              Gap(15),
              CustomText(text: errormsg,color: Colors.white,weight: FontWeight.w500,fontsize: 14,),
            ],
          )) ;
}
