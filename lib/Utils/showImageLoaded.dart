import 'package:flutter/material.dart';
import 'package:foodism/Constraint/string_constraint.dart';

import '../Constraint/font_constraint.dart';
import '../Constraint/image_constraint.dart';
import 'buildRedButton.dart';
eventIsNowUnderReviewBs(BuildContext context) {
  return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        return Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.035, vertical: size.height * 0.15),
            child: Container(
                height: size.height * 0.6,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15))),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.035,
                      vertical: size.height * 0.02),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: size.height * 0.25,
                        width: size.width,
                        child: Image.asset(ImageConstraint.drawerFood),
                      ),
                      SizedBox(
                        height: size.height * 0.06,
                      ),
                      Text(
                        "Registration is successful",
                        style: TextStyle(
                            fontSize: size.width * 0.055,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: AppFont.loraRegular),
                      ),
                      Padding(
                        padding:  EdgeInsets.symmetric(vertical: size.height * 0.02),
                        child: Text("Team Foodism will shortly connect with you on your preferred mode of communication.",textAlign: TextAlign.center,style: TextStyle(fontFamily: AppFont.latoRegular,fontSize: size.width * 0.04,color: Colors.black,)),
                      ),
                      SizedBox(
                        height: size.height * 0.02,
                      ),
                      buildButton(
                          size: size,
                          widthSize: 0.4,
                          heightSize: 0.06,
                          fontSize: 0.05,
                          onTap: () {
                            Navigator.pop(context, true);
                          },
                          text: StringConstraint.okay),
                    ],
                  ),
                )));
      });
}
