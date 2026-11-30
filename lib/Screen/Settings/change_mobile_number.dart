import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Settings/bloc/mobileNumberUpdatedBloc.dart';
import 'package:foodism/Screen/Settings/entity/changeMobileVerify_request.dart';
import 'package:foodism/Screen/Settings/state/country_code_state.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/default_popup.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/buildRedButton.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/settingPageTextField.dart';
import '../../Utils/tab_controller.dart';
import '../../main.dart';
import 'bloc/changeMobileVerifyBloc.dart';
import 'bloc/country_code_bloc.dart';
import 'entity/country_code_response.dart';
import 'entity/mobileNumberUpdatedRequest.dart';

class ChangeMobile extends StatefulWidget {
  const ChangeMobile({Key? key}) : super(key: key);

  @override
  State<ChangeMobile> createState() => _ChangeMobileState();
}

class _ChangeMobileState extends State<ChangeMobile> {
  TextEditingController numberController = TextEditingController();

  TextEditingController passCodeController = TextEditingController();

  // int _start = 30;
  // late Timer _timer;
  bool countDownComplete = false;
  bool buttonDisable = true;
  bool visibility = false;
  bool submitOn = false;
  CoutryCode dropdownValue = CoutryCode();
  final CountryCodeBloc countryCodeBloc = CountryCodeBloc();
  List<CoutryCode> countryCodeList = [];

  bool verificationColumnShow = false;
  final ChangeMobileVerifyBloc changeMobileVerifyBloc =
  ChangeMobileVerifyBloc();
  final ChangeMobileVerifyRequest changeMobileRequest =
  ChangeMobileVerifyRequest();

  final MobileNumberUpdatedBloc mobileNumberUpdatedBloc =
  MobileNumberUpdatedBloc();
  final MobileNumberUpdatedRequest mobileNumberUpdatedRequest =
  MobileNumberUpdatedRequest();

  ///Firebase Auth
  FirebaseAuth auth = FirebaseAuth.instance;
  var receivedID = '';

  ///Getting Country Code
  listenForCountryCode() {
    print("CDFFED");
    countryCodeBloc.countryCodeState.listen((value) async {
      print("X!");
      if (value.isCompleted()) {
        print("X@");
        if (value.data!.success == true) {
          print("X#");
          countryCodeList = value.data!.data!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (value.data!.data![i].name!.toLowerCase() == "india") {
              dropdownValue = value.data!.data![i];
            }
          }

          setState(() {});
          // }
        } else {
          print("X%");
        }
      }
      if (value.isError()) {
        print("X*");
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  listenForMobileVerification() {
    changeMobileVerifyBloc.changeMobileVerifyState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          value.data!.message!.showToast(context);
          auth.verifyPhoneNumber(
            phoneNumber: "${dropdownValue.phonecode}${numberController.text.toString()}",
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
          } else {
            setState(() {
              value.data!.errors![0].message!.showToast(context);
            });
          }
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

  listenForMobileUpdatedSuccessfully() {
    mobileNumberUpdatedBloc.mobileNumberUpdatedState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          defaultPopup(context, StringConstraint.mobileNumberUpdatedSuccessfully);
          // value.data!.message!.showToast(context);
          // var a = await mobileNumberUpdatedSuccessfullyBs();
          // if (a == true) {
          //   AppUtils.instance.popScreen(context);
          // }
          if (mounted) {
            setState(() {});
          }
        }
        // else {
        //   print(value.data!.errors![0].message!);
        //
        //   print(
        //       ">>>>>>>>>>>>>>>>>>>>><<<<<<<<${value.data!.errors![0].message!}");
        //   setState(() {
        //     value.data!.errors![0].message!.showToast(context);
        //   });
        // }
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
  void initState() {
    // TODO: implement initState
    super.initState();
    listenForCountryCode();
    listenForMobileVerification();
    countryCodeBloc.countryCodeDS();
    numberController = TextEditingController(text: getUserNumber() == "null" ? "" : getUserNumber());
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:buildAppBar(name: StringConstraint.changeMobileNumber, context: context, size: size,backGroundColor: AppColors.scaffoldBackGroundColor,textColor: AppColors.appBarBlackText),
      body: Container(
          height: size.height,
          width: size.width,
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15))),
          child: _buildPadding(size)),
      floatingActionButton: Visibility(
        visible: MediaQuery.of(context).viewInsets.bottom == 0.0,
        child: FloatingActionButton(
            onPressed: () {},
            backgroundColor: AppColors.appRedColor,
            child: const Icon(Icons.add)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
      const AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }


  Widget _buildPadding(Size size) => StreamBuilder<CountryCodeState>(
      stream: countryCodeBloc.countryCodeState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Center(child: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return buildPadding(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return buildPadding(size);
        }
        return buildPadding(size);
      });


  Widget buildPadding(Size size) {
    return SingleChildScrollView(
      child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.height * 0.03),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StringConstraint.enterNewMobileNumber,
                  style: TextStyle(
                      fontSize: size.width * 0.05,
                      fontFamily: AppFont.latoSemiBold,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: size.height * 0.01,
                ),
                Text(
                  StringConstraint.verifyMobileBigText,
                  style: TextStyle(
                      fontSize: size.width * 0.042,
                      fontFamily: AppFont.latoRegular,
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: size.height * 0.04,
                ),

                IgnorePointer(
                  ignoring: verificationColumnShow,
                  child: Row(
                    children: [
                      Container(
                        height: size.height * 0.045,
                        decoration: BoxDecoration(
                            color: AppColors.containerColor1,
                            borderRadius:
                            BorderRadius.circular(50.0)),
                        // width: size.width * 0.18,
                        child: DropdownButton<CoutryCode>(
                          underline: Container(
                            height: 1,
                            color: Colors.transparent,
                          ),
                          iconSize: size.width * 0.06,
                          style: TextStyle(
                            fontFamily: AppFont.latoRegular,
                            fontSize: size.width * 0.04,
                            color: AppColors.fontColor,
                          ),
                          value: dropdownValue.phonecode == null
                              ? null
                              : dropdownValue,

                          dropdownColor: AppColors.containerColor1,
                          icon: Icon(
                            Icons.arrow_drop_down_outlined,
                            color: AppColors.textFontColor1,
                          ),
                          iconEnabledColor:
                          AppColors.textFontColor1,
                          // Array list of items
                          items: countryCodeList
                              .map((CoutryCode items) {
                            return DropdownMenuItem(
                              value: items,
                              child: Text("   ${items.phonecode}"),
                            );
                          }).toList(),
                          onChanged: (CoutryCode? newValue) {
                            print(newValue!.toJson().toString());
                            setState(() {
                              dropdownValue = newValue;
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        width: size.width * 0.02,
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: size.height * 0.000),
                          child: Container(
                            height: size.height * 0.045,
                            child: TextField(
                                readOnly:
                                submitOn == true ? true : false,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(
                                      10)
                                ],
                                style: ProfileConstraint
                                    .searchHintTextStyle(size),
                                cursorColor:
                                AppColors.textFontColor1,
                                keyboardType: TextInputType.number,
                                controller: numberController,
                                decoration: InputDecoration(
                                  contentPadding:
                                  const EdgeInsets.fromLTRB(
                                      10, 0, 0, 0),
                                  filled: true,
                                  fillColor:
                                  AppColors.containerColor1,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius:
                                    BorderRadius.circular(
                                      50.0,
                                    ),
                                  ),
                                  hintText:
                                  StringConstraint.phoneNumber,
                                  hintStyle: ProfileConstraint
                                      .searchHintTextStyle(size),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius:
                                    BorderRadius.circular(
                                      50.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius:
                                    BorderRadius.circular(
                                      50.0,
                                    ),
                                  ),
                                )),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                // SettingPageTextField(
                //   keyBoardType: TextInputType.number,
                //   labelText:StringConstraint.mobile,
                //   size: size,
                //   controller: numberController,
                //   readOnly: submitOn == true ? true : false,
                // ),

                SizedBox(
                  height: size.height * 0.03,
                ),

                SettingButtonWidget(
                  size: size,
                  text: StringConstraint.sendOtp,
                  onTap: () {
                    if (submitOn == false) {
                      if (numberController.text.isEmpty) {
                        "Enter number first!".showToast(context);
                      } else if (numberController.text.length !=
                          10) {
                        "Please enter 10 digit valid number!"
                            .showToast(context);
                      } else {
                        changeMobileRequest.countryCode =
                            dropdownValue.phonecode;
                        changeMobileRequest.newPhoneNumber =
                        numberController.text.toString();
                        print(changeMobileRequest.toJson());
                        changeMobileVerifyBloc.changeMobileDs(
                            changeMobileVerifyRequest:
                            changeMobileRequest);
                        listenForMobileVerification();
                      }
                    }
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
                      Text(
                          StringConstraint
                              .enterYourVerificationCode,
                          style: TextStyle(
                              fontFamily: AppFont.loraRegular,
                              fontSize: size.width * 0.05,
                              fontWeight: FontWeight.bold)),
                      SizedBox(
                        height: size.height * 0.007,
                      ),
                      Text(StringConstraint.otpSentTo +
                          numberController.text),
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
                        onSubmit: (value) {
                          submitOn = true;
                        },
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
                                      BorderRadius.circular(
                                          10)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: size.width * 0.07,
                                      vertical:
                                      size.height * 0.017),
                                  primary: Colors.white,
                                  backgroundColor: AppColors
                                      .primaryColor, // Background Color
                                ),
                                onPressed: () {
                                  changeMobileRequest
                                      .newPhoneNumber =
                                  numberController.text.toString();
                                  changeMobileVerifyBloc
                                      .changeMobileDs(
                                      changeMobileVerifyRequest:
                                      changeMobileRequest);
                                },
                                child: const Text(
                                    StringConstraint.resendOtp)),
                            TextButton(
                                style: TextButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(
                                          10)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: size.width * 0.07,
                                      vertical:
                                      size.height * 0.017),
                                  primary: Colors.white,
                                  backgroundColor: AppColors
                                      .primaryColor, // Background Color
                                ),
                                onPressed: () {
                                  if (passCodeController
                                      .text.length ==
                                      6) {
                                    mobileNumberUpdatedRequest
                                        .countryCode =
                                        dropdownValue.phonecode;
                                    mobileNumberUpdatedRequest
                                        .newPhoneNumber =
                                    numberController.text.toString();
                                    mobileNumberUpdatedRequest.otp =
                                        passCodeController.text;
                                    mobileNumberUpdatedBloc
                                        .mobileUpdatedDs(
                                        mobileNumberUpdatedRequest:
                                        mobileNumberUpdatedRequest);
                                    listenForMobileUpdatedSuccessfully();
                                  } else {
                                    StringConstraint.enterValidOTP
                                        .showToast(context);
                                  }
                                },
                                child: const Text(
                                    StringConstraint.submit)),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ])),
    );
  }

  mobileNumberUpdatedSuccessfullyBs() {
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
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.035,
                        vertical: size.height * 0.025),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: size.height * 0.25,
                          width: size.width,
                          child: Image.asset(ImageConstraint.drawerFood),
                        ),
                        SizedBox(
                          height: size.height * 0.06,
                        ),
                        Text(
                          "Mobile number updated successfully !",
                          style: TextStyle(
                              fontSize: size.width * 0.045,
                              fontWeight: FontWeight.bold,
                              color: Colors.black54,
                              fontFamily: AppFont.loraRegular),
                        ),
                        SizedBox(
                          height: size.height * 0.06,
                        ),
                        buildButton(
                            size: size,
                            widthSize: 0.4,
                            heightSize: 0.07,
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

  Future<void> verifyOTPCode() async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: receivedID,
        smsCode: passCodeController.text,
      );
      await auth.signInWithCredential(credential).then((value) async {
        mobileNumberUpdatedRequest.countryCode =
            dropdownValue.phonecode;
        mobileNumberUpdatedRequest.newPhoneNumber =
        numberController.text.toString();
        mobileNumberUpdatedBloc.mobileUpdatedDs(
            mobileNumberUpdatedRequest:
            mobileNumberUpdatedRequest);
      });
    } catch (e) {
      // setState(() {
      //   indicator = false;
      // });
      // 'Wrong otp'.showToast(context);
    }
  }


}
