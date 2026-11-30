/// File Name : loginOrSignup.dart
/// Created by: Aatman Shah
/// Created Date : 30-AUGUST-2022
/// Purpose : for login

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Screen/Login/login_screen.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Constraint/string_constraint.dart';
import 'app_utils.dart';

///Login Or Sign Up Bottom Sheet
loginOrSignupBottomSheet(BuildContext context) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.028, vertical: size.height * 0.35),
          child: Container(
              height: size.height * 0.18,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              child: LayoutBuilder(
                  builder: (context,constraint){
                    return Padding(
                      padding:  EdgeInsets.symmetric(vertical: constraint.maxHeight * 0.06,horizontal: constraint.maxWidth * 0.03),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Sign Up Or Login Text
                      Text(StringConstraint.signInOrSignUp,style: PopUpBottomSheet.popUpHeading(size),),

                          /// Confirmation Message
                          Text(
                            StringConstraint.youMustSignInToViewMore,
                            style: PopUpBottomSheet.popUpSubHeading(size: size),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ///Cancel Button
                              InkWell(
                                onTap: () {
                                  AppUtils.instance.popScreen(context);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.appRedColor),
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                                  height: constraint.maxHeight * 0.25,
                                  width: constraint.maxWidth * 0.27,
                                  child: Center(
                                    child: Text(
                                      StringConstraint.cancel,
                                      style: PopUpBottomSheet.popUpButtonText(size: size, color: AppColors.primaryColor),
                                    ),
                                  ),
                                ),
                              ),
                              ///Sign IN Button
                              InkWell(
                                onTap: () {
                                  AppUtils.instance.pushScreen(context, const LoginScreen(),isRemoveUntil: true);
                                },
                                child: Padding(
                                  padding:  EdgeInsets.only(left: constraint.maxWidth * 0.04),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.appRedColor,
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                    height: constraint.maxHeight * 0.25,
                                    width: constraint.maxWidth * 0.27,
                                    child: Center(
                                      child: Text(
                                        StringConstraint.signIn,
                                        style: PopUpBottomSheet.popUpButtonText(size: size, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  }
              )
          ),
        );
      });
}


/// Terms and Condition
termsConditionBottomSheet(BuildContext context) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.028, vertical: size.height * 0.35),
          child: Container(
              height: size.height * 0.18,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              child: LayoutBuilder(
                  builder: (context,constraint){
                    return Padding(
                      padding:  EdgeInsets.symmetric(vertical: constraint.maxHeight * 0.06,horizontal: constraint.maxWidth * 0.03),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Sign Up Or Login Text
                          Text(StringConstraint.alert,style: PopUpBottomSheet.popUpHeading(size),),

                          /// Confirmation Message
                          Text(
                            StringConstraint.termsAcceptAlert,
                            style: PopUpBottomSheet.popUpSubHeading(size: size),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ///Close
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                  // AppUtils.instance.pushScreen(context, LoginScreen());
                                },
                                child: Padding(
                                  padding:  EdgeInsets.only(left: constraint.maxWidth * 0.04),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.appRedColor,
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                    height: constraint.maxHeight * 0.25,
                                    width: constraint.maxWidth * 0.27,
                                    child: Center(
                                      child: Text(
                                        StringConstraint.close,
                                        style: PopUpBottomSheet.popUpButtonText(size: size, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  }
              )
          ),
        );
      });
}


/// App Close Bottom Sheet
appCloseBottomSheet(BuildContext context) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.028, vertical: size.height * 0.35),
          child: Container(
              height: size.height * 0.18,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              child: LayoutBuilder(
                  builder: (context,constraint){
                    return Padding(
                      padding:  EdgeInsets.symmetric(vertical: constraint.maxHeight * 0.06,horizontal: constraint.maxWidth * 0.03),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Sign Up Or Login Text
                          Text("${StringConstraint.exit} Foodism",style: PopUpBottomSheet.popUpHeading(size),),

                          /// Confirmation Message
                          Text(
                            StringConstraint.closeMsg,
                            style: PopUpBottomSheet.popUpSubHeading(size: size),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ///Cancel Button
                              InkWell(
                                onTap: () {
                                  AppUtils.instance.popScreen(context);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.appRedColor),
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                                  height: constraint.maxHeight * 0.25,
                                  width: constraint.maxWidth * 0.27,
                                  child: Center(
                                    child: Text(
                                      StringConstraint.cancel,
                                      style: PopUpBottomSheet.popUpButtonText(size: size, color: AppColors.primaryColor),
                                    ),
                                  ),
                                ),
                              ),
                              /// Exit Button
                              InkWell(
                                onTap: () {
                                  SystemNavigator.pop();
                                  },
                                child: Padding(
                                  padding:  EdgeInsets.only(left: constraint.maxWidth * 0.04),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.appRedColor,
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                    height: constraint.maxHeight * 0.25,
                                    width: constraint.maxWidth * 0.27,
                                    child: Center(
                                      child: Text(
                                        StringConstraint.exit,
                                        style: PopUpBottomSheet.popUpButtonText(size: size, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  }
              )
          ),
        );
      });
}
