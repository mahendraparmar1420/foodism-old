import 'package:flutter/material.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Settings/change_email.dart';
import 'package:foodism/Screen/Settings/change_mobile_number.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/buildRowWidget.dart';

class ChangeDetails extends StatefulWidget {
  const ChangeDetails({Key? key}) : super(key: key);

  @override
  State<ChangeDetails> createState() => _ChangeDetailsState();
}

class _ChangeDetailsState extends State<ChangeDetails> {

  @override
  Widget build(BuildContext context) {
    print("User Number is ${getUserNumber()}");
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:buildAppBar(name: StringConstraint.changeDetails, context: context, size: size,backGroundColor: AppColors.scaffoldBackGroundColor,textColor: AppColors.appBarBlackText),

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
                  children: [
                    ///Change Mobile Number
                    buildRowWidget(
                        size: size,
                        onTap: () {
                          // getUserNumber() == "null" ? StringConstraint.phoneNumberNotUpdated.showToast(context):
                          AppUtils.instance.pushScreen(context, ChangeMobile());
                        },
                        image: ImageConstraint.mobile,
                        text: StringConstraint.changeMobileNumber),
                    SizedBox(
                      height: size.height * 0.025,

                    ),

                    ///Change Email Id
                    // buildRowWidget(
                    //     size: size,
                    //     onTap: () {
                    //       AppUtils.instance.pushScreen(context, ChangeEmail());
                    //     },
                    //     image: ImageConstraint.email,
                    //     text: StringConstraint.changeEmailId),
                  ],
                )),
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
