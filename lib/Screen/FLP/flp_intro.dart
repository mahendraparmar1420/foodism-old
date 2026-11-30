import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:intro_slider/intro_slider.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';

class FLPIntro extends StatefulWidget {
  const FLPIntro({Key? key}) : super(key: key);

  @override
  State<FLPIntro> createState() => _FLPIntroState();
}

class _FLPIntroState extends State<FLPIntro> {
  List<Widget> slides = [
    Image.asset(FLPIntroImage.first),
    Image.asset(FLPIntroImage.second),
    Image.asset(FLPIntroImage.third),
    Image.asset(FLPIntroImage.fourth),
    Image.asset(FLPIntroImage.fifth),
    Image.asset(FLPIntroImage.sixth),
    Image.asset(FLPIntroImage.seven),
    Image.asset(FLPIntroImage.eight),
    Image.asset(FLPIntroImage.nine),
    Image.asset(FLPIntroImage.ten),
    Image.asset(FLPIntroImage.eleven),
    Image.asset(FLPIntroImage.twelve),
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(
          size: size,
          context: context,
          name: StringConstraint.flpIntro,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: IntroSlider(
        listCustomTabs: slides,
        onDonePress: (){
          AppUtils.instance.popScreen(context);
        },
        onSkipPress:(){
          AppUtils.instance.popScreen(context);
        } ,
        skipButtonStyle: ButtonStyle(
          shape: MaterialStateProperty.all<OutlinedBorder>(const StadiumBorder()),
          foregroundColor: MaterialStateProperty.all<Color>(AppColors.primaryColor),
          // backgroundColor: MaterialStateProperty.all<Color>(inactiveColor),
        ),
        doneButtonStyle: ButtonStyle(
          shape: MaterialStateProperty.all<OutlinedBorder>(const StadiumBorder()),
          foregroundColor: MaterialStateProperty.all<Color>(AppColors.primaryColor),
          // backgroundColor: MaterialStateProperty.all<Color>(inactiveColor),
        ),
        scrollPhysics: BouncingScrollPhysics(),

        nextButtonStyle: ButtonStyle(
          shape: MaterialStateProperty.all<OutlinedBorder>(const StadiumBorder()),
          foregroundColor: MaterialStateProperty.all<Color>(AppColors.primaryColor),
          // backgroundColor: MaterialStateProperty.all<Color>(inactiveColor),
        ),
        indicatorConfig: IndicatorConfig(colorActiveIndicator: AppColors.primaryColor,typeIndicatorAnimation: TypeIndicatorAnimation.sizeTransition,sizeIndicator: 7),
      ),
    );
  }
}
