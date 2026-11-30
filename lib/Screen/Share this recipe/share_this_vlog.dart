import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/image_constraint.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/app_utils.dart';

ShareThisVlog({required BuildContext context}) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        // final FlutterShareMe flutterShareMe = FlutterShareMe();

        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.028, vertical: size.height * 0.23),
          child: Container(
            height: size.height * 0.48,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(15))),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.035,
                  vertical: size.height * 0.025),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Share this treat",
                        style: TextStyle(
                            fontSize: size.width * 0.05,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.loraRegular,
                            decoration: TextDecoration.underline,
                            decorationThickness: 2,
                            decorationColor: AppColors.appRedColor),
                      ),
                      InkWell(
                          onTap: () {
                            AppUtils.instance.popScreen(context);
                          },
                          child: Icon(Icons.close))
                    ],
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  Container(
                    color: Colors.grey.shade100,
                    height: size.height * 0.14,
                    width: size.width,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: size.width * 0.03),
                      child: Row(
                        children: [
                          Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10)),
                              height: size.height * 0.113,
                              width: size.width * 0.25,
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    "https://st3.depositphotos.com/1001071/18640/i/450/depositphotos_186401906-stock-photo-tandoori-naan-roti-indian-flat.jpg",
                                    fit: BoxFit.cover,
                                  ))),
                          SizedBox(
                            width: size.width * 0.035,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  child: Text(
                                    "Paratha making on indian streets",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontFamily: AppFont.loraRegular,
                                        fontSize: size.width * 0.05,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                                Text("08 Nov 2022",
                                    style: TextStyle(
                                        fontFamily: AppFont.latoRegular,
                                        fontSize: size.width * 0.038))
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  Text(StringConstraint.shareTheLinkWith,
                      style: TextStyle(
                          fontFamily: AppFont.loraRegular,
                          fontSize: size.width * 0.043,
                          fontWeight: FontWeight.w600)),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                    child: Container(
                      height: size.height * 0.05,
                      width: size.width * 0.6,
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () async {
                              // Directory tempDir = await getTemporaryDirectory();
                              // var path =
                              //     "${tempDir.path}/${recipeOrEvent == "recipe" ? "Foodism-Recipe" : "Foodism-Event"}.png";
                              // var filePath = await downloadFromDio(
                              //     "${StringConstraint.s3ImageURL}/${image[0] == "/" ? image.substring(1, image.length) : image}",
                              //     path.toString());
                              // Share.shareFiles(['$filePath'],
                              //     text:
                              //         "https://staging.d1y3par5ky7iqw.amplifyapp.com/${recipeOrEvent == "recipe" ? "recipe-details" : "event-details"}/${recipeOrEvent == "recipe" ? "$id" : "$slug"}");
                              // // FlutterShare.share(
                              // //     title:
                              // //         "https://foodism.xyz/${recipeOrEvent}/$slug");
                            },
                            child: Image.asset(
                              ImageConstraint.shareOther,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.grey.shade100,
                    height: size.height * 0.11,
                    width: size.width,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.025,
                          vertical: size.height * 0.01),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                StringConstraint.treatLink,
                                style: TextStyle(fontSize: size.width * 0.045),
                              ),
                              InkWell(
                                  onTap: () {
                                    Clipboard.setData(ClipboardData(
                                        text:
                                            "https://staging.d1y3par5ky7iqw.amplifyapp.com/treat-details/007"));
                                    // // text:
                                    // //     "https://foodism.xyz/${recipeOrEvent}/$slug"));
                                    "Link Copied".showToast(context);
                                  },
                                  child: Icon(Icons.copy))
                            ],
                          ),
                          Flexible(
                            child: Text(
                                "https://staging.d1y3par5ky7iqw.amplifyapp.com/treat-details/007",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: size.width * 0.045)),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      });
}
