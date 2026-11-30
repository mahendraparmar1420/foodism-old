import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/button_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../Constraint/component_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Utils/referShare.dart';
import '../Login/dynamic_link/home_view_model.dart';

class ReferralScreen extends StatefulWidget {
  const ReferralScreen({Key? key}) : super(key: key);

  @override
  State<ReferralScreen> createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(size: size, context: context, name: StringConstraint.refer, backGroundColor: AppColors.scaffoldBackGroundColor, textColor: AppColors.appBarBlackText),

      body: Column(
        children: [
          Expanded(
            child: Container(
              height: size.height,
              width: size.width,
              decoration: ComponentConstraint.whiteDecoration,
              child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child:
                  Stack(
                    children: [
                      /// For Show Earn 50 Points With Stroke
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(),
                          ListView.builder(
                              itemCount: 4,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context,index){
                                return Text(
                                  StringConstraint.earnPoints,
                                  style: TextStyle(
                                    fontSize: size.width * 0.14,
                                    fontFamily: AppFont.latoRegular,
                                    foreground: Paint()
                                      ..style = PaintingStyle.stroke
                                      ..strokeWidth = 1
                                      ..color = AppColors.primaryColor.withOpacity(double.parse("0.${index+3}")),
                                  ),
                                );
                              })
                        ],
                      ),

                      /// Above Widget
                      Container(
                        height: size.height * 1,
                        width: size.width * 1,
                        child: LayoutBuilder(
                          builder: (context,constraint){
                            return Column(
                              children: [

                                ///Text 50 Foodism Points
                                ///Text at Referral Sign up
                                Padding(
                                  padding:  EdgeInsets.symmetric(vertical: size.height * 0.02),
                                  child: Container(
                                    width:  constraint.maxWidth,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(StringConstraint.referHeading1,style: TextStyle(
                                            fontSize: constraint.maxWidth * 0.085,
                                            fontFamily: AppFont.cooperMdBT,

                                            fontWeight: FontWeight.w500),),
                                        Text(StringConstraint.referHeading2,style: TextStyle(
                                            fontSize: constraint.maxWidth * 0.085,
                                            fontFamily: AppFont.cooperMdBT,
                                            color: AppColors.textFontColor2,
                                            fontWeight: FontWeight.w500),),
                                      ],
                                    ),
                                  ),
                                ),


                                Padding(
                                  padding:  EdgeInsets.symmetric(vertical: constraint.maxHeight * 0.02),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ///How it Works
                                      Row(
                                        children: [
                                          Container(
                                              width: constraint.maxWidth * 0.1,
                                              child: Icon(Icons.info_outline)),
                                          Text(StringConstraint.howItWorks,style: TextStyle(
                                              fontSize: constraint.maxWidth * 0.055,
                                              fontFamily: AppFont.latoBold,
                                              fontWeight: FontWeight.w500)),
                                        ],
                                      ),

                                      SizedBox(height: constraint.maxHeight * 0.03),

                                      ///invite your friend
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [

                                          Container(
                                            width: constraint.maxWidth * 0.1,
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: constraint.maxHeight * 0.01,
                                                  width: 2,
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColors.textFontColor2,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  width: 8,
                                                  height: 8,
                                                ),
                                                Container(
                                                  height: constraint.maxHeight * 0.05,
                                                  width: 2,
                                                  decoration: BoxDecoration(
                                                      color: AppColors.primaryColor.withOpacity(0.4)),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Text(StringConstraint.shareYourCode,style: TextStyle(
                                              fontSize: constraint.maxWidth * 0.05,
                                              fontFamily: AppFont.latoRegular,
                                              fontWeight: FontWeight.w500)),
                                        ],
                                      ),





                                      ///They Sign-Up... Text
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [

                                          Container(
                                            width: constraint.maxWidth * 0.1,
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: constraint.maxHeight * 0.013,
                                                  width: 2,
                                                  decoration: BoxDecoration(
                                                      color: AppColors.primaryColor.withOpacity(0.4)),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColors.textFontColor2,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  width: 8,
                                                  height: 8,
                                                ),
                                                Container(
                                                  height: constraint.maxHeight * 0.046,
                                                  width: 2,
                                                  decoration: BoxDecoration(
                                                      color: AppColors.primaryColor.withOpacity(0.4)),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Text(StringConstraint.successfulReferral,style: TextStyle(
                                              fontSize: constraint.maxWidth * 0.05,
                                              fontFamily: AppFont.latoRegular,
                                              fontWeight: FontWeight.w500)),
                                        ],
                                      ),


                                      ///You are earning... Text
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [

                                          Container(
                                            width: constraint.maxWidth * 0.1,
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: constraint.maxHeight * 0.013,
                                                  width: 2,
                                                  decoration: BoxDecoration(
                                                      color: AppColors.primaryColor.withOpacity(0.4)),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColors.textFontColor2,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  width: 8,
                                                  height: 8,
                                                ),

                                              ],
                                            ),
                                          ),
                                          Text(StringConstraint.youAndYourFriend,style: TextStyle(
                                              fontSize: constraint.maxWidth * 0.05,
                                              fontFamily: AppFont.latoRegular,
                                              fontWeight: FontWeight.w500)),
                                        ],
                                      ),

                                      Padding(
                                        padding:  EdgeInsets.only(top:size.height * 0.015,bottom: size.height * 0.05),
                                        child: Row(
                                          children: [
                                            Container( width: constraint.maxWidth * 0.05,),
                                            Text(StringConstraint.termsCondition,style: TextStyle(color: Colors.grey,fontFamily: AppFont.latoRegular),),
                                          ],
                                        ),
                                      ),


                                      Padding(
                                        padding:  EdgeInsets.symmetric(vertical: constraint.maxHeight * 0.01,),
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(horizontal: 10),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 5),
                                          decoration:  BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(color: AppColors.primaryColor),
                                            borderRadius: BorderRadius.all(Radius.circular(8)),
                                          ),
                                          child:Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 10),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text("${getReferCode()}",),
                                                InkWell(
                                                    onTap: () {
                                                      Clipboard.setData(
                                                          ClipboardData(text: "${getReferCode()}"));
                                                      "Refer Code Copied!!!".showToast(context);
                                                    },
                                                    child: const Icon(
                                                      Icons.copy_all_outlined,
                                                    )),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),



                                      ButtonUI(text: StringConstraint.referNow, textColor: Colors.white, cardBackgroundColor: Colors.black,isIcon: false,radius: 20,onTap: () async {

                                        var a = await HomeViewModel().deeplinkApi.createReferralLink("${getReferCode()}");
                                        Share.share(a);
                                        //  referShare(text: "",context: context);
                                      }),


                                    ],
                                  ),
                                ),

                              ],
                            );
                          },
                        ),
                      ),

                    ],
                  )
              ),
            ),
          ),
        ],
      ),
    );
  }
}