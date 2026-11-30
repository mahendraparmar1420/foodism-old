/// File Name : change_mobile_number.dart
/// Created by: Aatman Shah
/// Created Date : 27-AUGUST-2022
/// Purpose : for changing user's mobile number

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Screen/Settings/bloc/deleteAccountConfirmBloc.dart';
import 'package:foodism/Screen/Settings/bloc/deleteAccountRequestBloc.dart';
import 'package:foodism/Screen/Settings/entity/deleteAccountConfirmRequest.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/settingPageTextField.dart';
import '../../Utils/tab_controller.dart';
import '../../internet_checker.dart';
import '../../main.dart';
import '../Account/model/bloc/me_bloc.dart';
import '../Account/model/entity/me_response.dart';
import '../Login/login_screen.dart';

class DeleteAccount extends StatefulWidget {
  const DeleteAccount({Key? key}) : super(key: key);

  @override
  State<DeleteAccount> createState() => _DeleteAccountState();
}

class _DeleteAccountState extends State<DeleteAccount> {
  TextEditingController numberController = TextEditingController();
  TextEditingController passCodeController = TextEditingController();

  // int _start = 30;
  // late Timer _timer;
  bool countDownComplete = false;
  bool buttonDisable = true;
  bool visibility = false;
  String? fullNumber = '';

  bool verificationColumnShow = false;

  DeleteAccountRequestBloc deleteAccountBloc = DeleteAccountRequestBloc();
  DeleteAccountConfirmBloc deleteAccountConfirmBloc =
  DeleteAccountConfirmBloc();
  DeleteAccountConfirmRequest deleteAccountConfirmRequest =
  DeleteAccountConfirmRequest();

  MeData profileData = MeData();
  MeBloc meBloc = MeBloc();

  FirebaseAuth auth = FirebaseAuth.instance;
  var receivedID = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDataViewProfile();
    listenForDeleteAccountConfirm();
    listenForDeleteAccountRequest();
  }

  getDataViewProfile() async {
    if (await statusChecker() == InternetConnectionStatus.connected) {
      meBloc.me();
      listenForViewProfile();
    } else {
      noInternetNavigator(context);
    }
  }

  listenForViewProfile() {
    meBloc.meState.listen((value) async {
      print("X1");
      if (value.isCompleted()) {
        print("X2");
        if (value.data!.data != null) {
          print("X3");
          profileData = value.data!.data!;
          // banner.insert(0,
          //     "${StringConstraint.s3ProfileURL}${value.data!.data!.images![0].imagePath}");
          print("folofof${profileData.gender.toString()}");
          numberController.text = profileData.phNumber.toString();
          print(profileData.phNumber.toString());
          print(profileData.countryCode.toString());
          print(profileData.countryCode.toString());
          setState(() {
            fullNumber =
            '${profileData.countryCode.toString()}${profileData.phNumber.toString()}';
          });
          if (mounted) {
            setState(() {});
          }
        } else {
          print("X4");
          // print(">>>>>>>>>>>>>>>>" + value.data!.errors![0].message.toString());
        }
      }
      if (value.isError()) {
        print("Value is ${value.error}");

        StringConstraint.somethingWrong.showToast(context);
        // print(">>>>>>>>>>>>>>>>>>"+value.error.toString());
      }
    });
  }

  getDataForDeleteAccountRequest() async {
    if (await statusChecker() == InternetConnectionStatus.connected) {
      deleteAccountBloc.deleteAccount();
    } else {
      noInternetNavigator(context);
    }
  }

  listenForDeleteAccountRequest() {
    deleteAccountBloc.deleteAccountState.listen((value) async {
      if (value.isCompleted()) {
        print("EnteredXXXXXXXXXXXXXXXXXX");
        if (value.data!.success == true) {
          value.data!.message!.showToast(context);
          auth.verifyPhoneNumber(
            phoneNumber: fullNumber,
            verificationCompleted: (PhoneAuthCredential credential) async {
              await auth.signInWithCredential(credential).then(
                    (valueIn) {
                  setState(() {});
                },
              );
            },
            verificationFailed: (FirebaseAuthException e) {
              'firebase verification failed'.showToast(context);
              print(e.message);
            },
            codeSent: (String verificationId, int? resendToken) {
              receivedID = verificationId;
              // otpFieldVisibility = true;
              setState(() {});
            },
            codeAutoRetrievalTimeout: (String verificationId) {
              // 'timeout'.showToast(context);
              print('TimeOut');
            },
          );
          verificationColumnShow = true;
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  listenForDeleteAccountConfirm() {
    deleteAccountConfirmBloc.deleteAccountConfirmState.listen((value) {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          value.data!.message!.showToast(context);
          SharedPref.localStorage.remove(SharedPrefConstraint.token);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
                (route) => false,
          );
          if (mounted) {
            setState(() {});
          }
        } else {
          value.data!.message!.showToast(context);
        }
      }
      if (value.isError()) {
        print("x5");

        print("Value IsError");

        if (value.error == DioErrorType.response) {
          print(true);
        }
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(
          name: StringConstraint.deleteAccount,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),

      // appBar: AppBarShow.appBarShow(color: Colors.white),
      //
      // backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15))),
          child: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.04,
                    vertical: size.height * 0.03),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringConstraint.enterMobileNumber,
                        style: TextStyle(
                            fontSize: size.width * 0.05,
                            fontFamily: AppFont.latoSemiBold,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: size.height * 0.01,
                      ),
                      Text(
                        StringConstraint.verifyMobileForDeleteBigText,
                        style: TextStyle(
                            fontSize: size.width * 0.042,
                            fontFamily: AppFont.latoRegular,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: size.height * 0.04,
                      ),
                      SettingPageTextField(
                        labelText: StringConstraint.mobile,
                        keyBoardType: TextInputType.phone,
                        size: size,
                        controller: numberController,
                        readOnly: true,
                      ),
                      SizedBox(
                        height: size.height * 0.03,
                      ),
                      SettingButtonWidget(
                        size: size,
                        text: StringConstraint.sendOtp,
                        onTap: () {
                          getDataForDeleteAccountRequest();
                        },
                      ),
                      SizedBox(
                        height: size.height * 0.03,
                      ),
                      Visibility(
                        visible: verificationColumnShow,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(StringConstraint.enterYourVerificationCode,
                                style: TextStyle(
                                    fontSize: size.width * 0.05,
                                    fontFamily: AppFont.latoSemiBold,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(
                              height: size.height * 0.007,
                            ),
                            Text(
                              StringConstraint.otpSentTo +
                                  profileData.phNumber.toString(),
                              style: TextStyle(
                                  fontSize: size.width * 0.042,
                                  fontFamily: AppFont.latoRegular,
                                  fontWeight: FontWeight.w500),
                            ),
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
                              fieldsAlignment: MainAxisAlignment.spaceEvenly,
                              eachFieldWidth: size.width * 0.12,
                              onSubmit: (value) {
                                verifyOTPCode();
                              },
                              eachFieldHeight: size.height * 0.06,

                              /// Show Box in PINPUT
                              selectedFieldDecoration: BoxDecoration(
                                border: Border.all(color: Colors.black45),
                                borderRadius:
                                BorderRadius.circular(size.width * 0.03),
                              ),
                              followingFieldDecoration: BoxDecoration(
                                border: Border.all(color: Colors.black45),
                                borderRadius:
                                BorderRadius.circular(size.width * 0.03),
                              ),
                              submittedFieldDecoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                borderRadius:
                                BorderRadius.circular(size.width * 0.03),
                                //color: Colors.white,
                              ),

                              withCursor: true,
                              pinAnimationType: PinAnimationType.fade,
                            ),
                            SizedBox(
                              height: size.height * 0.025,
                            ),

                            ///Timer
                            // Center(
                            //   child: Visibility(
                            //     visible: _start != 30,
                            //     child: Text(
                            //       " 00:${_start < 10 ? "0$_start" : _start.toString()}",
                            //       textAlign: TextAlign.center,
                            //       style: TextStyle(
                            //           fontSize: size.width * 0.04,
                            //           color: AppColors.primaryColor),
                            //     ),
                            //   ),
                            // ),
                            // Visibility(
                            //   visible: _start == 30,
                            //   child: Container(
                            //     height: size.height * 0.028,
                            //   ),
                            // ),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.025),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  TextButton(
                                      style: TextButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(10)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.07,
                                            vertical: size.height * 0.017),
                                        primary: Colors.white,
                                        backgroundColor: AppColors
                                            .primaryColor, // Background Color
                                      ),
                                      onPressed: () {
                                        getDataForDeleteAccountRequest();
                                      },
                                      child: const Text(
                                          StringConstraint.resendOtp)),
                                  TextButton(
                                      style: TextButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(10)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.07,
                                            vertical: size.height * 0.017),
                                        primary: Colors.white,
                                        backgroundColor: AppColors
                                            .primaryColor, // Background Color
                                      ),
                                      onPressed: () {
                                        if (passCodeController.text.length ==
                                            6) {
                                          verifyOTPCode();
                                          // deleteAccountConfirmRequest.otp =
                                          //     passCodeController.text;

                                        } else {
                                          StringConstraint.enterValidOTP
                                              .showToast(context);
                                        }
                                      },
                                      child:
                                      const Text(StringConstraint.submit)),
                                ],
                              ),
                            )
                          ],
                        ),
                      )
                    ])),
          )),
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

  Future<void> verifyOTPCode() async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: receivedID,
        smsCode: passCodeController.text,
      );
      await auth.signInWithCredential(credential).then((value) async {
        deleteAccountConfirmBloc.deleteAccountConfirmDs();
      });
    } catch (e) {
      // setState(() {
      //   indicator = false;
      // });
      'Wrong otp'.showToast(context);
    }
  }

// void startTimer() {
//   const onesec = Duration(seconds: 01);
//   _timer = Timer.periodic(onesec, (Timer timer) {
//     if (_start == 1) {
//       setState(() {
//         countDownComplete = false;
//         _start = 30;
//         //Sent Otp button Disable
//         buttonDisable = true;
//         // Timer Disable
//         _timer.cancel();
//       });
//     } else {
//       setState(() {
//         countDownComplete = true;
//         buttonDisable = false;
//         visibility = true;
//         _start--;
//       });
//     }
//   });
// }
}
