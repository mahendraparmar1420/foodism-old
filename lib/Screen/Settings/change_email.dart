import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:pinput/pin_put/pin_put.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/settingPageTextField.dart';

class ChangeEmail extends StatefulWidget {
  const ChangeEmail({Key? key}) : super(key: key);

  @override
  State<ChangeEmail> createState() => _ChangeEmailState();
}

class _ChangeEmailState extends State<ChangeEmail> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passCodeController = TextEditingController();

  int _start = 30;
  late Timer _timer;
  bool countDownComplete = false;
  bool buttonDisable = true;
  bool visibility = false;

  bool verificationColumnShow = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarShow.appBarShow(color: Colors.white),

      backgroundColor: AppColors.scaffoldBackGroundColor,
      body: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(children: [
            ///Appbar
            AppBarGlobal(
                size: size, appBarText: StringConstraint.changeEmailId),
            Container(
                height: size.height,
                width: size.width,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15))),
                child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.03),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            StringConstraint.enterNewEmailId,
                            style: TextStyle(
                                fontSize: size.width * 0.05,
                                fontFamily: AppFont.latoSemiBold,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          Text(
                            StringConstraint.verifyEmailBigText,
                            style: TextStyle(
                                fontSize: size.width * 0.042,
                                fontFamily: AppFont.latoRegular,
                                fontWeight: FontWeight.w500),
                          ),
                          SizedBox(
                            height: size.height * 0.04,
                          ),


                          SettingPageTextField(
                            keyBoardType: TextInputType.emailAddress,
                            labelText:StringConstraint.emailAddress,
                            size: size,
                            controller: emailController,
                            readOnly: false,
                          ),

                          SizedBox(
                            height: size.height * 0.03,
                          ),

                          SettingButtonWidget(size: size, text: StringConstraint.sendOtp, onTap:  () {
                            if (emailController.text.isEmpty) {
                              "Enter valid Email Id".showToast(context);
                            } else {
                              this.setState(() {
                                verificationColumnShow = true;
                                startTimer();
                              });
                            }
                          },),




                          SizedBox(
                            height: size.height * 0.03,
                          ),
                          Visibility(
                            visible: verificationColumnShow,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    StringConstraint
                                        .enterYourVerificationCode,
                                    style: TextStyle(
                                        fontSize: size.width * 0.05,
                                        fontFamily: AppFont.latoSemiBold,
                                        fontWeight: FontWeight.w600)),
                                SizedBox(
                                  height: size.height * 0.007,
                                ),
                                Text(StringConstraint.otpSentTo +
                                    emailController.text,style: TextStyle(
                                    fontSize: size.width * 0.042,
                                    fontFamily: AppFont.latoRegular,
                                    fontWeight: FontWeight.w500),),
                                SizedBox(
                                  height: size.height * 0.04,
                                ),

                                ///Pin-put
                                PinPut(
                                  textStyle: TextStyle(
                                      color: Colors.black,
                                      fontSize: size.width * 0.05),
                                  cursorColor: AppColors.primaryColor,
                                  fieldsCount: 6,
                                  keyboardType: TextInputType.number,
                                  useNativeKeyboard: true,
                                  controller: passCodeController,
                                  checkClipboard: true,
                                  fieldsAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  eachFieldWidth: size.width * 0.12,
                                  onSubmit: (value) {},
                                  eachFieldHeight: size.height * 0.06,

                                  /// Show Box in PINPUT
                                  selectedFieldDecoration: BoxDecoration(
                                    border: Border.all(color: Colors.black45),
                                    borderRadius: BorderRadius.circular(
                                        size.width * 0.03),
                                  ),
                                  followingFieldDecoration: BoxDecoration(
                                    border: Border.all(color: Colors.black45),
                                    borderRadius: BorderRadius.circular(
                                        size.width * 0.03),
                                  ),
                                  submittedFieldDecoration: BoxDecoration(
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(
                                        size.width * 0.03),
                                    //color: Colors.white,
                                  ),

                                  withCursor: true,
                                  pinAnimationType: PinAnimationType.fade,
                                ),
                                SizedBox(
                                  height: size.height * 0.03,
                                ),

                                ///Timer
                                Center(
                                  child: Visibility(
                                    visible: _start != 30,
                                    child: Text(
                                      " 00:${_start < 10 ? "0$_start" : _start.toString()}",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: size.width * 0.04,
                                          color: AppColors.primaryColor),
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible: _start == 30,
                                  child: Container(
                                    height: size.height * 0.028,
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.025),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton(

                                          style: TextButton.styleFrom(
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.07,
                                                vertical:
                                                size.height * 0.017),
                                            primary: Colors.white,
                                            backgroundColor: _start == 30
                                                ? AppColors.primaryColor
                                                : Colors
                                                .black45, // Background Color
                                          ),
                                          onPressed: () {
                                            _start == 30
                                                ? startTimer()
                                                : null;
                                          },
                                          child: const Text(
                                              StringConstraint.resendOtp)),
                                      TextButton(

                                          style: TextButton.styleFrom(
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.07,
                                                vertical:
                                                size.height * 0.017),
                                            primary: Colors.white,
                                            backgroundColor: AppColors.primaryColor, // Background Color
                                          ),
                                          onPressed: () {},
                                          child: const Text(
                                              StringConstraint.submit)),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                        ])))
          ])),
      floatingActionButton: Visibility(
        visible: MediaQuery.of(context).viewInsets.bottom == 0.0,
        child: FloatingActionButton(
            onPressed: () {},
            backgroundColor: AppColors.appRedColor,
            child: const Icon(Icons.add)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
      AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }

  void startTimer() {
    const onesec = Duration(seconds: 01);
    _timer = Timer.periodic(onesec, (Timer timer) {
      if (_start == 1) {
        setState(() {
          countDownComplete = false;
          _start = 30;
          //Sent Otp button Disable
          buttonDisable = true;
          // Timer Disable
          _timer.cancel();
        });
      } else {
        setState(() {
          countDownComplete = true;
          buttonDisable = false;
          visibility = true;
          _start--;
        });
      }
    });
  }
}
