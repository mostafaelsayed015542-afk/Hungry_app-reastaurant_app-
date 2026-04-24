import 'package:flutter/material.dart';

class ProfileTextfiled extends StatelessWidget {
  const ProfileTextfiled({
    super.key,
    required this.controller,
    required this.text, this.keybourdtype,
  });
  final TextEditingController controller;
  final String text;
  final TextInputType? keybourdtype;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      cursorColor: Colors.white,
      keyboardType: keybourdtype,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: text,

        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}
