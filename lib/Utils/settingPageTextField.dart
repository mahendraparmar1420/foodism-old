import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';

import '../Constraint/color_constraint.dart';

class SettingPageTextField extends StatelessWidget {
  final String labelText;
  final Size size;
  final dynamic controller;
  final bool readOnly;
  final dynamic keyBoardType;
  const SettingPageTextField({Key? key,required this.size,required this.labelText,this.controller,required this.readOnly,required this.keyBoardType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(fontFamily: AppFont.loraRegular,),
      keyboardType: keyBoardType,
      readOnly: readOnly,
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(
            color: AppColors.fontColor,
            fontSize: size.width * 0.05),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.black45,
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black45),
        ),
      ),
      cursorColor: Colors.black,
    );
  }
}



class SettingButtonWidget extends StatelessWidget {
  final Size size;
  final VoidCallback onTap;
  final String text;
  const SettingButtonWidget({Key? key,required this.size,required this.text,required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.all(
                    Radius.circular(10))),
            height: size.height * 0.055,
            width: size.width * 0.28,
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: AppFont.latoRegular,
                    fontSize: size.width * 0.045),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

