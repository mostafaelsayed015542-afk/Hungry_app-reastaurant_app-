import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';

class CustomTextfilled extends StatefulWidget {
  const CustomTextfilled({
    super.key,
    required this.hint,
    required this.ispassword,
    required this.controller, this.color, this.textcolor, this.iconcolor, 
  });
  final String hint;
  final bool ispassword;
 final Color? color;
 final Color? textcolor; 
  final Color? iconcolor; 
  final TextEditingController controller;


  @override
  State<CustomTextfilled> createState() => _CustomTextfilledState();
}

class _CustomTextfilledState extends State<CustomTextfilled> {
  late bool _obsecuretext;
  @override
  void initState() {
    _obsecuretext = widget.ispassword;
    super.initState();
  }

  void _togglepassword() {
    setState(() {
      _obsecuretext = !_obsecuretext;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'please fill ${widget.hint}';
        }
        null;
      },
      style: TextStyle(color: widget.textcolor),
      
      obscureText: _obsecuretext,
      cursorColor: Colors.white,
      cursorHeight: 15,
      decoration: InputDecoration(
        fillColor: widget.color ??Colors.white,
        filled: true,
        hintText: widget.hint,
        hintStyle: TextStyle(color:widget. textcolor ?? AppColors().primary),
        suffixIcon: widget.ispassword
            ? GestureDetector(
                onTap: () {
                  _togglepassword();
                },
                child: Icon(CupertinoIcons.eye,color: widget.iconcolor??Colors.white,),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
