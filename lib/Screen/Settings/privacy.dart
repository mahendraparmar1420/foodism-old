/// File Name : privacy.dart
/// Created by: Aatman Shah
/// Created Date : 27-AUGUST-2022
/// Purpose : for privacy setting
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Screen/Blocked%20Account/blocked_screen.dart';
import 'package:foodism/Screen/Settings/bloc/email_visibility_bloc.dart';
import 'package:foodism/Screen/Settings/bloc/mobile_number_visibility_bloc.dart';
import 'package:foodism/Screen/Settings/entity/email_visibility_request.dart';
import 'package:foodism/Screen/Settings/entity/mobile_number_visibility_request.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/buildRowWidget.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/tab_controller.dart';
import '../../internet_checker.dart';
import '../../main.dart';
import '../Account/model/bloc/me_bloc.dart';
import '../Account/model/entity/me_response.dart';

class Privacy extends StatefulWidget {
  const Privacy({Key? key}) : super(key: key);

  @override
  State<Privacy> createState() => _PrivacyState();
}

class _PrivacyState extends State<Privacy> {
  bool on1 = false;
  bool on2 = false;

  MobileNumberVisibilityRequest mobileNumberVisibilityRequest =
      MobileNumberVisibilityRequest();
  MobileNumberVisibilityBloc mobileNumberVisibilityBloc =
      MobileNumberVisibilityBloc();

  EmailVisibilityRequest emailVisibilityRequest = EmailVisibilityRequest();
  EmailVisibilityBloc emailVisibilityBloc = EmailVisibilityBloc();

  MeData profileData = MeData();
  MeBloc meBloc = MeBloc();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDataAll();
  }

  getDataAll() async {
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
          SharedPref.localStorage.setBool(SharedPrefConstraint.viewMobile,profileData.mobileVisibility == 1 ? true : false);
          SharedPref.localStorage.setBool(SharedPrefConstraint.viewEmail,profileData.emailVisibility == 1 ? true : false);
          on1 = profileData.mobileVisibility == 1 ? true : false;
          on2 = profileData.emailVisibility == 1 ? true : false;
          setState(() {});
        }
      }
    });
  }

  listenForMobileNumberVisibility(bool val) {
    mobileNumberVisibilityBloc.mobileNumberVisibilityState.listen((value) {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          value.data!.message!.showToast(context);
          SharedPref.localStorage.setBool(SharedPrefConstraint.viewMobile,val);
          if (mounted) {
            setState(() {});
          }
        }else{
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
        if (value.error == DioErrorType.response) {
          print(true);
        }
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  listenForEmailVisibility(bool val) {
    emailVisibilityBloc.emailVisibilityState.listen((value) {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          value.data!.message!.showToast(context);
          SharedPref.localStorage.setBool(SharedPrefConstraint.viewMobile,val);
          if (mounted) {
            setState(() {});
          }
        }else{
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
      appBar:buildAppBar(name: StringConstraint.privacy, context: context, size: size,backGroundColor: AppColors.scaffoldBackGroundColor,textColor: AppColors.appBarBlackText),

      // appBar: AppBarShow.appBarShow(color: Colors.white),
      //
      // backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15))),
          child: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.04,
                    vertical: size.height * 0.03),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ///Blocked Accounts
                      buildRowWidget(
                          size: size,
                          onTap: () {
                            AppUtils.instance
                                .pushScreen(context, BlockedScreen());
                          },
                          image: ImageConstraint.blockedAccounts,
                          text: StringConstraint.blockedAccounts),
                      SizedBox(
                        height: size.height * 0.02,
                      ),

                      ///Phone Number Visibility
                      buildSwitchRowWidget(
                          size: size,
                          onTap: () {},
                          image: ImageConstraint.mobile,
                          text: StringConstraint.phoneNumberVisibility,
                          onToggle: (val1) {
                            setState(() {
                              on1 = val1!;
                              mobileNumberVisibilityRequest
                                  .mobileVisibility = val1;
                              mobileNumberVisibilityBloc.mobileVisibilityDs(
                                  mobileNumberVisibilityRequest:
                                      mobileNumberVisibilityRequest);
                              listenForMobileNumberVisibility(val1);
                            });
                          },
                          status: on1),
                      SizedBox(
                        height: size.height * 0.025,
                      ),

                      ///Email Id Visibility
                      buildSwitchRowWidget(
                          size: size,
                          onTap: () {},
                          image: ImageConstraint.email,
                          text: StringConstraint.emailAddressVisibility,
                          onToggle: (val2) {
                            setState(() {
                              on2 = val2!;
                              emailVisibilityRequest.emailVisibility = val2;
                              emailVisibilityBloc.emailVisibilityDs(
                                  emailVisibilityRequest:
                                      emailVisibilityRequest);
                              listenForEmailVisibility(val2);
                            });
                          },
                          status: on2),
                    ])),
          )),
      floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
          AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }
}
