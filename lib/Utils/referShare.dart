/// File Name : share_this_recipe.dart
/// Created by: Aatman Shah
/// Created Date : 29-AUGUST-2022
/// Purpose : for sharing recipes
// import 'package:external_path/external_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../Screen/Login/dynamic_link/home_view_model.dart';

referShare({
  required BuildContext context,
  required String text,
}) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        //final FlutterShareMe flutterShareMe = FlutterShareMe();

        return InkWell(
          onTap: () {
            AppUtils.instance.popScreen(context);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.1, vertical: size.height * 0.4),
            child: InkWell(
              onTap: () {},
              child: Container(
                height: size.height * 0.2,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15))),
                child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.035,
                        vertical: size.height * 0.025),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                            // color: Colors.pink,
                            //   height: size.height * 0.05,
                            child: Icon(
                          Icons.share,
                          size: size.width * 0.075,
                        )),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.05),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  /// TODO
                                  //     SocialSharePlugin.shareToFeedInstagram(path: ImageConstraint.appLogo,type:);
                                },
                                child: Container(
                                    width: size.width * 0.1,
                                    // height: size.height * 0.1,
                                    child: Image.asset(
                                        ImageConstraint.instagramRedeem)),
                              ),
                              InkWell(
                                onTap: () async {
                                  /// TODO

                                  var a = await HomeViewModel()
                                      .deeplinkApi
                                      .createReferralLink("${getReferCode()}");
                                  // FlutterShareMe().shareToWhatsApp(msg: a);
                                },
                                child: Container(
                                    width: size.width * 0.1,
                                    // height: size.height * 0.1,
                                    child: Image.asset(
                                        ImageConstraint.whatsappRedeem)),
                              ),
                              InkWell(
                                onTap: () async {
                                  try {
                                    /// TODO

                                    // await FlutterShareMe().shareToFacebook(
                                    //     msg: "www.foodism.xyz/${getReferCode()}");
                                  } catch (e) {
                                    print(":::::::::::${e.toString()}");
                                  }
                                },
                                child: Container(
                                    width: size.width * 0.1,
                                    // height: size.height * 0.1,
                                    child: Image.asset(
                                        ImageConstraint.facebookRedeem)),
                              ),
                              InkWell(
                                onTap: () async {
                                  /// TODO

                                  var a = await HomeViewModel()
                                      .deeplinkApi
                                      .createReferralLink("${getReferCode()}");
                                  //   FlutterShareMe().shareToSystem(msg: a);
                                },
                                child: Container(
                                    width: size.width * 0.1,
                                    // height: size.height * 0.1,
                                    child: Image.asset(
                                        ImageConstraint.shareRedeem)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
          ),
        );
      });
}
