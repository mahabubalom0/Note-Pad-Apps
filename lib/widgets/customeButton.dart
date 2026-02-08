import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Customebutton extends StatelessWidget {
  String text;
  Color boxcolor;
  Color? textColor;
  VoidCallback onTap;

  Customebutton({
    super.key,
    required this.onTap,
    required this.text,
    required this.boxcolor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0,top: 8,bottom: 8,),
        child: Container(
          height: 40.0,
          width: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.0),
            color: boxcolor,
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 21.0,
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
