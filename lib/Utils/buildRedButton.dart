import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Constraint/string_constraint.dart';

class buildButton extends StatelessWidget {
  const buildButton(
      {Key? key,
      required this.size,
      required this.widthSize,
      required this.heightSize,
      required this.fontSize,
      required this.onTap,
      required this.text,
      this.icon})
      : super(key: key);

  final Size size;
  final double widthSize;
  final double heightSize;
  final double fontSize;
  final GestureTapCallback onTap;
  final String text;
  final bool? icon;

  @override
  Widget build(BuildContext context) {
    return icon == true
        ? ElevatedButton.icon(
            icon: Icon(Icons.add, color: AppColors.appRedColor),
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
                elevation: 0,
                primary: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: AppColors.appRedColor,width: 1.5))),
            label: Text(text,
                style: TextStyle(
                    fontFamily: AppFont.latoRegular,
                    color: AppColors.appRedColor,
                    fontSize: size.width * fontSize)),
          )
        : Padding(
          padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
          child: SizedBox(
            height: size.height * 0.06,
            width: size.width,
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: size.width * 0.025),
              child: ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                    primary: AppColors.appRedColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                child: Text(text,
                    style: TextStyle(
                        fontFamily: AppFont.latoRegular,
                        fontSize: size.width * 0.05)),
              ),
            ),
          ),
        );
  }
}
