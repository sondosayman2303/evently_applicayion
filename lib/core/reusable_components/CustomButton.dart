import 'package:assignment/core/resources/ColorsManager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  String title;
  void Function() onPress;
  CustomButton ({required this.title, required this.onPress});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:double.infinity,
      height: 58,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsManager.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          )
        ),
          onPressed:onPress ,
          child: Text(title,style: TextStyle(
              color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),)),
    );
  }
}
