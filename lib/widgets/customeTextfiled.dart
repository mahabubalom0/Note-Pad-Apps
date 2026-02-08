import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:writingpad/utlis/AllColors.dart';

class Custometextfiled extends StatelessWidget {
  String laveltext;
  String hintText;
  Widget? suffixIcon;
  Widget? prefixIcon;
  final String? Function(String?)? validator;
  TextEditingController controller;
  Custometextfiled({
    super.key,
    required this.laveltext,
    required this.hintText,
    required this.controller,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22.0),
        color: AllColors.white.withOpacity(0.5),
      ),
      child: TextFormField(
        validator: validator,
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          labelText: laveltext,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          border: UnderlineInputBorder(
            borderRadius: BorderRadius.circular(22.0),
            borderSide: BorderSide(color: AllColors.purple, strokeAlign: 20.0),
          ),
        ),
      ),
    );
  }
}
