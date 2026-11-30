import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Burger%20Menu/burger_menu_screen.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../../Utils/buildRedButton.dart';

class AddBusiness extends StatefulWidget {
  const AddBusiness({Key? key}) : super(key: key);

  @override
  State<AddBusiness> createState() => _AddBusinessState();
}

class _AddBusinessState extends State<AddBusiness> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: LayoutBuilder(builder: (context, constraint) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                StringConstraint.marketOpeningSoon,
                style: TextStyle(
                    fontSize: constraint.maxWidth * 0.065,
                    fontFamily: AppFont.cooperMdBT,
                    fontWeight: FontWeight.w500),
              ),
            ),
            Image.asset(ImageConstraint.foodismMagazine),

            // Center(
            //   child: buildButton(
            //     size: MediaQuery.of(context).size,
            //     fontSize: 0.05,
            //     heightSize: 0.05,
            //     widthSize: 0.55,
            //     text: StringConstraint.registrationForm,
            //     onTap: () {
            //       AppUtils.instance.pushScreen(context, BurgerMenu());
            //       // Navigator.pop(context);
            //     },
            //   ),
            // ),
          ],
        );
      }),
    );
  }
}
