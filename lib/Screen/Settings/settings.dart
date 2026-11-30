/// File Name : settings.dart
/// Created by: Aatman Shah
/// Created Date : 26-AUGUST-2022
/// Purpose : for settings
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Screen/Settings/change_details.dart';
import 'package:foodism/Screen/Settings/delete_account.dart';
import 'package:foodism/Screen/Settings/privacy.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/buildRowWidget.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/app_utils.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool on = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(
          name: StringConstraint.settings,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: Container(
        height: size.height,
        width: size.width,
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15))),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.04, vertical: size.height * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///Notification
                buildSwitchRowWidget(
                    size: size,
                    onTap: () {},
                    image: ImageConstraint.notificationBell,
                    text: StringConstraint.notification,
                    onToggle: (val) {
                      setState(() {
                        on = val!;
                      });
                    },
                    status: on),
                SizedBox(
                  height: size.height * 0.025,
                ),

                ///Privacy
                buildRowWidget(
                    size: size,
                    onTap: () {
                      AppUtils.instance.pushScreen(context, const Privacy());
                    },
                    image: ImageConstraint.privacyPolicy,
                    text: StringConstraint.privacy),
                SizedBox(
                  height: size.height * 0.025,
                ),

                ///Delete Accounts
                buildRowWidget(
                    size: size,
                    onTap: () {
                      getUserNumber() == "null"
                          ? StringConstraint.phoneNumberNotUpdated
                              .showToast(context)
                          : AppUtils.instance
                              .pushScreen(context, const DeleteAccount());
                    },
                    image: ImageConstraint.deleteAccount,
                    text: StringConstraint.deleteAccount),
                SizedBox(
                  height: size.height * 0.025,
                ),

                ///Change Details
                buildRowWidget(
                    size: size,
                    onTap: () {
                      AppUtils.instance
                          .pushScreen(context, const ChangeDetails());
                    },
                    image: ImageConstraint.changeDetails,
                    text: StringConstraint.changeDetails)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
