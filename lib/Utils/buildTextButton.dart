import 'package:flutter/material.dart';

import '../Constraint/font_constraint.dart';

class BuildTextButton extends StatelessWidget {

  final Color decorationColor;
  final String text;
  final Color textColor;
  final GestureTapCallback onTap;
  final GlobalKey? globalKey;


  const BuildTextButton({
    required this.text,
    required this.textColor,
    required this.decorationColor,
    required this.onTap,
    required this.globalKey,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, constraint) {
          return InkWell(
            onTap: onTap,
            child: Text(text,
              key: globalKey,
              style: TextStyle(
                fontSize: constraint.maxWidth * 0.185,
                  color: textColor,
                  fontWeight: textColor == Colors.black ? FontWeight.w600 : FontWeight.w500,
                  fontFamily: AppFont.latoRegular,
             //     decoration: decorationColor == Colors.white ? TextDecoration.none : TextDecoration.underline,
             //      decorationThickness: 2,
                  // decorationColor: decorationColor
              ),
            ),
          );
        }
    );
  }
  }
