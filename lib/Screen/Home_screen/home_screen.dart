import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/events_screen.dart';
import 'package:foodism/Screen/Home_screen/Treats/treats_screen.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:provider/provider.dart';

import '../../Constraint/get_user_data.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/buildTextButton.dart';
import '../../Utils/loginOrSignup.dart';
import '../../Utils/tab_controller.dart';
import '../../chatModule/chatted_user_list.dart';
import '../Intro/Home Screen/notification_dm_intro.dart';
import '../Intro/Home Screen/recipeBottomIntro.dart';
import '../Notification/notification_screen.dart';
import 'Recipes/recipes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  NotificationDMIntro notificationDMIntro = NotificationDMIntro();
  RecipeBottomIntro recipeBottomIntro = RecipeBottomIntro();

  @override
  void initState() {
    super.initState();
    notificationDMIntro.createTutorial();
    recipeBottomIntro.createTutorial();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    ///Show Recipe/Event/Treats Tab
    if (Provider.of<AppWalkThroughChanger>(context, listen: true)
            .mainThreeTab ==
        true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 100), () {
          recipeBottomIntro.showTutorial(context);
        });
        Provider.of<AppWalkThroughChanger>(context, listen: false)
            .mainThreeTabChange(false);
      });
    }

    ///Show Notification Intro
    if (Provider.of<AppWalkThroughChanger>(context, listen: true)
            .notificationDM ==
        true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          notificationDMIntro.showTutorial(context);
        });
        Provider.of<AppWalkThroughChanger>(context, listen: false)
            .notificationFilterValue(false);
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Foodism Text Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.02,
                      vertical: size.height * 0.005),
                  child: Image.asset(
                    ImageConstraint.logoFoodismText,
                    width: size.width * 0.37,
                    filterQuality: FilterQuality.high,
                    // height: size.height * 0.045,
                  ),
                ),
                Row(
                  children: [
                    ///Chat Icon
                    InkWell(
                      onTap: () {
                        if (getUserToken() == "") {
                          loginOrSignupBottomSheet(context);
                        } else {
                          AppUtils.instance
                              .pushScreen(context, const ChattedUserList());
                        }
                      },
                      child: Image.asset(
                        key: notificationDMIntro.dMKey,
                        ImageConstraint.chat,
                        width: size.width * 0.08,
                        filterQuality: FilterQuality.high,
                        // height: size.height * 0.035,
                      ),
                    ),

                    ///Notification Icon
                    InkWell(
                      onTap: () {
                        if (getUserToken() == "") {
                          loginOrSignupBottomSheet(context);
                        } else {
                          AppUtils.instance
                              .pushScreen(context, const NotificationScreen());
                        }
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.02,
                        ),
                        child: Image.asset(
                          key: notificationDMIntro.notificationKey,
                          ImageConstraint.notification,
                          width: size.width * 0.08,
                          // height: size.height * 0.035,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ///Recipes Icon
                  SizedBox(
                    height: size.height * 0.035,
                    width: size.width * 0.25,
                    child: BuildTextButton(
                        globalKey: recipeBottomIntro.recipeBoxKey,
                        text: StringConstraint.recipes,
                        textColor:
                            Provider.of<RecipeController>(context, listen: true)
                                        .value ==
                                    0
                                ? Colors.black
                                : Colors.black45,
                        decorationColor:
                            Provider.of<RecipeController>(context, listen: true)
                                        .value ==
                                    0
                                ? Colors.red
                                : Colors.white,
                        onTap: () {
                          setState(() {
                            Provider.of<RecipeController>(context,
                                    listen: false)
                                .changeRecipeTab(0);
                          });
                        }),
                  ),

                  // /// Events Icon
                  // Container(
                  //   height: size.height * 0.035,
                  //   width: size.width * 0.25,
                  //   child: BuildTextButton(
                  //       globalKey: recipeBottomIntro.eventBoxKey,
                  //       text: StringConstraint.events,
                  //       textColor:
                  //           Provider.of<RecipeController>(context, listen: true)
                  //                       .value ==
                  //                   1
                  //               ? Colors.black
                  //               : Colors.black45,
                  //       decorationColor:
                  //           Provider.of<RecipeController>(context, listen: true)
                  //                       .value ==
                  //                   1
                  //               ? Colors.red
                  //               : Colors.white,
                  //       onTap: () {
                  //         setState(() {
                  //           Provider.of<RecipeController>(context,
                  //                   listen: false)
                  //               .changeRecipeTab(1);
                  //         });
                  //       }),
                  // ),
                  //
                  // ///Treats Icon
                  // Container(
                  //   height: size.height * 0.035,
                  //   width: size.width * 0.25,
                  //   child: BuildTextButton(
                  //       globalKey: recipeBottomIntro.treatBoxKey,
                  //       text: StringConstraint.treats,
                  //       textColor:
                  //           Provider.of<RecipeController>(context, listen: true)
                  //                       .value ==
                  //                   2
                  //               ? Colors.black
                  //               : Colors.black45,
                  //       decorationColor:
                  //           Provider.of<RecipeController>(context, listen: true)
                  //                       .value ==
                  //                   2
                  //               ? Colors.red
                  //               : Colors.white,
                  //       onTap: () {
                  //         setState(() {
                  //           Provider.of<RecipeController>(context,
                  //                   listen: false)
                  //               .changeRecipeTab(2);
                  //         });
                  //       }),
                  // ),
                ],
              ),
            ),
          ],
        ),

        /// Second Light Red Row
        Provider.of<RecipeController>(context, listen: true).value == 0
            ? BuildRecipes(
                size: size,
              )
            : Provider.of<RecipeController>(context, listen: true).value == 1
                ? BuildEvents(size: size)
                : BuildVlogs(
                    size: size,
                  ),
      ],
    );
  }
}
