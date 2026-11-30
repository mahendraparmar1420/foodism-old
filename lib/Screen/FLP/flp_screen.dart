import 'package:flutter/material.dart';
import 'package:flutter_animation_progress_bar/flutter_animation_progress_bar.dart';
import 'package:foodism/Screen/FLP/flp_intro.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import 'flp_main_screen.dart';
import 'model/bloc/flp_eligibility_bloc.dart';
import 'model/entity/flp_eligibility_response.dart';
import 'model/state/flp_eligibility_state.dart';

class FlpScreen extends StatefulWidget {
  const FlpScreen({Key? key}) : super(key: key);

  @override
  State<FlpScreen> createState() => _FlpScreenState();
}

class _FlpScreenState extends State<FlpScreen> {
  FLPEligibilityState flpEligibilityState = FLPEligibilityState();
  FlpEligibilityBloc flpEligibilityBloc = FlpEligibilityBloc();
  List<FLP_Eligibility> flpEligibility = [];

  @override
  void initState() {
    flpEligibilityBloc.getUserBalanceDS();
    flpEligibilityScreen();
    super.initState();
  }

  flpEligibilityScreen() {
    flpEligibilityBloc.flpEligibilityState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          flpEligibility = value.data!.data!;
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: buildAppBar(
          size: size,
          context: context,
          name: StringConstraint.eligibility,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          width: size.width,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
          ),
          child: _mainWidget(size),
        ),
      ),
      floatingActionButton: InkWell(
        onTap: (){
          AppUtils.instance.pushScreen(context, const FLPIntro());
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.info_outline,size: size.height * 0.035,color: Colors.black),
        ),
      ),
    );
  }

  Widget _mainWidget(Size size) => StreamBuilder<FLPEligibilityState>(
      stream: flpEligibilityBloc.flpEligibilityState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: CustomLoader(size: size.width * 0.2),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(size);
        }
        return mainWidget(size);
      });

  mainWidget(Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: size.width * 0.1, horizontal: size.width * 0.08),
      child: flpEligibility.isEmpty
          ? CustomLoader(size: size.width * 0.02)
          : SizedBox(
              width: size.width,
              child: Column(
                children: [
                  ///Recipes
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          double.parse(flpEligibility[0]
                                      .completedPercentage!
                                      .toString()) <
                                  100.00
                              ? numberWidget(size: size, text: "1")
                              : iconWidget(size),
                          lineWidget(
                              size,
                              double.parse(flpEligibility[0]
                                              .completedPercentage!
                                              .toString()) <
                                          100.00 ||
                                      double.parse(flpEligibility[1]
                                              .completedPercentage!
                                              .toString()) <
                                          100.00
                                  ? Colors.grey.shade100
                                  : AppColors.primaryColor),
                        ],
                      ),
                      SizedBox(
                        width: size.width * 0.08,
                      ),
                      simpleWidget(
                        size: size,
                        title: "${flpEligibility[0].title}",
                        desc: "${flpEligibility[0].description}",
                        perc: double.parse(
                            flpEligibility[0].completedPercentage.toString()),
                        type: "Recipe",
                        requiredCount: flpEligibility[0].requiredCount!,
                        totalCount: flpEligibility[0].totalCount!,
                      ),
                    ],
                  ),

                  ///Reactions
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          double.parse(flpEligibility[1]
                                      .completedPercentage!
                                      .toString()) <
                                  100.00
                              ? numberWidget(size: size, text: "2")
                              : iconWidget(size),
                          lineWidget(
                              size,
                              double.parse(flpEligibility[1]
                                              .completedPercentage!
                                              .toString()) <
                                          100.00 ||
                                      double.parse(flpEligibility[2]
                                              .completedPercentage!
                                              .toString()) <
                                          100.00
                                  ? Colors.grey.shade100
                                  : AppColors.primaryColor),
                        ],
                      ),
                      SizedBox(
                        width: size.width * 0.08,
                      ),
                      simpleWidget(
                        size: size,
                        title: "${flpEligibility[1].title}",
                        desc: "${flpEligibility[1].description}",
                        perc: double.parse(
                            flpEligibility[1].completedPercentage.toString()),
                        type: "Reaction",
                        requiredCount: flpEligibility[1].requiredCount!,
                        totalCount: flpEligibility[1].totalCount!,
                      ),
                    ],
                  ),

                  ///Unique views
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          double.parse(flpEligibility[2]
                                      .completedPercentage!
                                      .toString()) <
                                  100.00
                              ? numberWidget(size: size, text: "3")
                              : iconWidget(size),
                        ],
                      ),
                      SizedBox(
                        width: size.width * 0.08,
                      ),
                      simpleWidget(
                        size: size,
                        title: "${flpEligibility[2].title}",
                        desc: "${flpEligibility[2].description}",
                        perc: double.parse(
                            flpEligibility[2].completedPercentage.toString()),
                        type: "View",
                        requiredCount: flpEligibility[2].requiredCount!,
                        totalCount: flpEligibility[2].totalCount!,
                      ),
                    ],
                  ),

                  ///You are eligible button
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.06),
                    child: InkWell(
                      onTap: () {
                        checkUserEligible() == true
                            ?
                        AppUtils.instance.pushScreen(
                                context,
                                FLPMainScreen(
                                    eligible: checkUserEligible() == true
                                        ? "true"
                                        : "false"))
                            : SizedBox();
                        // print(checkUserEligible());
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: checkUserEligible() == true
                                ? AppColors.primaryColor
                                : AppColors.lightGrey,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
                        height: size.height * 0.08,
                        width: size.width * 0.8,
                        child: Center(
                          child: Text(
                            StringConstraint.youAreEligible,
                            style: FlpConstraint.youAreEligibleButtonTextStyle(
                                size,
                                checkUserEligible() == true
                                    ? Colors.white
                                    : Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
    );
  }

  /// line show widget
  lineWidget(Size size, Color? color) {
    return Container(
      height: size.height * 0.13,
      width: 5,
      decoration: BoxDecoration(color: color),
    );
  }

  /// Simple Widget
  simpleWidget({
    required Size size,
    required String title,
    required String desc,
    dynamic perc,
    required int totalCount,
    required int requiredCount,
    required String type,
  }) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: FlpConstraint.flpBigHeaderTextStyle(size),
          ),
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.015),
            child: Text(
              "$totalCount Out of $requiredCount ${type == "Recipe" ? "Recipes" : type == "Reaction" ? "Reactions" : "Unique Views"}",
              style: FlpConstraint.flpSmallHeaderTextStyle(
                  size, AppColors.primaryColor),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
            child: Text(
              desc,
              style:
                  FlpConstraint.flpSmallHeaderTextStyle(size, Colors.black87),
            ),
          ),
          FAProgressBar(
              size: size.width * 0.03,
              backgroundColor: Colors.grey.shade400,
              progressColor: AppColors.appRedColor,
              currentValue: perc),
        ],
      ),
    );
  }

  /// number show widget
  numberWidget({required Size size, required String text}) {
    return Container(
      width: size.width * 0.08,
      height: size.height * 0.05,
      decoration:
          BoxDecoration(shape: BoxShape.circle, color: Colors.grey.shade400),
      child: Center(
        child: Text(
          text,
          style: FlpConstraint.checkCircleTextStyle(size),
        ),
      ),
    );
  }

  /// check Icon Widget
  iconWidget(Size size) => Container(
        width: size.width * 0.08,
        height: size.height * 0.05,
        decoration: BoxDecoration(
            shape: BoxShape.circle, color: AppColors.primaryColor),
        child: Icon(Icons.done_all_rounded,
            color: Colors.white, size: size.width * 0.05),
      );

  checkUserEligible() {
    if (flpEligibility[0].completedPercentage!.toString() == "100" &&
        flpEligibility[1].completedPercentage!.toString() == "100" &&
        flpEligibility[2].completedPercentage!.toString() == "100") {
      return true;
    } else {
      return false;
    }
  }
}
