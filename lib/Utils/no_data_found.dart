import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Constraint/string_constraint.dart';

class NoDataFound extends StatelessWidget {
  const NoDataFound({Key? key, required this.size}) : super(key: key);
final Size size;


  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
          StringConstraint.noDataFound,
          style: TextStyle(
              fontSize: size.width * 0.04,
              fontWeight: FontWeight.bold,
              fontFamily: AppFont.latoRegular,
              color: AppColors.primaryColor),
        ));
  }
}
