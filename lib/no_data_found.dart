import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';

import 'Constraint/font_constraint.dart';

class NoDataFoundColumn extends StatelessWidget {
  const NoDataFoundColumn({Key? key, required this.text}) : super(key: key);
  final String text;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            ImageConstraint.noDataFound,
            width: size.width * 0.35,
          ),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: size.width * 0.05,
              fontFamily: AppFont.loraRegular,
            ),
          )
        ],
      ),
    );
  }
}
