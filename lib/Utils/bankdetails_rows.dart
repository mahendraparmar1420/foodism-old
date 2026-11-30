import 'package:flutter/material.dart';

import '../Constraint/font_constraint.dart';

class BankDetailsRows extends StatelessWidget {
  const BankDetailsRows({Key? key, required this.text1, required this.text2})
      : super(key: key);
  final String text1;
  final String text2;


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Container(
            width: size.width * 0.42,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    text1,
                    style: TextStyle(
                        fontSize: size.width * 0.04,
                        fontFamily: AppFont.latoSemiBold),
                  ),
                  Text(
                    ":",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ])),
        SizedBox(width: size.width * 0.015),
        Flexible(
          child: Text(
            text2,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: size.width * 0.04,
                fontFamily: AppFont.latoRegular,
              ),
          ),
        ),
      ],
    );
  }
}

