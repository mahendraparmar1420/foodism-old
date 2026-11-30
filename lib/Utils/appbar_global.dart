import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:provider/provider.dart';

import '../Constraint/font_constraint.dart';
import '../Constraint/string_constraint.dart';
import 'app_utils.dart';
import 'dart:io';

import 'bottomNavigationController.dart';


class AppBarGlobal extends StatelessWidget {
   AppBarGlobal({
    Key? key,
    required this.size, required this.appBarText,
     this.IconColor,
     this.iconCheck,
    this.IconText,
  }) : super(key: key);

  final Size size;
  final bool? IconColor;
  final String appBarText;
  final bool? iconCheck;
  final String? IconText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height * 0.085,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    Provider.of<BottomNavigationController>(context, listen: false)
                        .changeController(false);
                    AppUtils.instance.popScreen(context);
                  },
                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: Platform.isAndroid ? 5.0 : 5.0),
                    child: Icon(
                      Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios,
                      size: size.width * 0.08,
                      color: IconColor == true ? AppColors. textFontColor1 : AppColors.primaryColor,
                    ),
                  ),
                ),
                Flexible(
                  child: Text(
                capitalizeAllSentence(appBarText),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontFamily: AppFont.latoRegular,letterSpacing: 0.5,
                        fontSize: size.width * 0.055,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          iconCheck == true ?
          InkWell(
            onTap: () {
              AppUtils.instance.popScreen(context);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Container(child: Text(IconText!,style: TextStyle(fontFamily: AppFont.latoSemiBold,color: AppColors.textFontColor1),)),
            ),
          ) : SizedBox.shrink(),
        ],
      ),
    );
  }
}



PreferredSizeWidget buildAppBar({required Size size, required BuildContext context,required String name,required Color backGroundColor,required Color textColor}) {
  return AppBar(
    backgroundColor: backGroundColor,
    elevation: 0,
    leadingWidth: size.width * 0.085,
    leading: InkWell(
      onTap: (){
        Provider.of<BottomNavigationController>(context, listen: false)
            .changeController(false);
        AppUtils.instance.popScreen(context);
      },
      child: Padding(
        padding:  EdgeInsets.only(left: size.width * 0.015),
        child: Icon(
          Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios_outlined,
          size: size.width * 0.09,
          color: AppColors.primaryColor,
        ),
      ),
    ),
    centerTitle: false,
    title: Text(
      capitalizeAllSentence(name),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: AppFont.latoRegular,letterSpacing: 0.5,
        fontSize: size.width * 0.055,
        color: textColor,
        fontWeight: FontWeight.w600,),
    ),
  );
}

