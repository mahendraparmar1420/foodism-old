import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';

class BuildElevatedRounded extends StatelessWidget {
  final String text;
  final Color background;
  final Color textColor;
  final String whichData;
  final GestureTapCallback onTap;

  const BuildElevatedRounded(
      {Key? key,
      required this.onTap,
      required this.textColor,
      required this.text,
        required this.whichData,
      required this.background})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context,constraint) {
        return ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            primary: background,
          ),
          child: Text(
            text,
            style: TextStyle(color: textColor,fontSize: whichData ==StringConstraint.recipes ? constraint.maxWidth * 0.12 : constraint.maxWidth * 0.1,fontFamily: AppFont.latoRegular,fontWeight: textColor == Colors.white ? FontWeight.w500 : FontWeight.w500),
          ),
        );
      }
    );
  }
}
