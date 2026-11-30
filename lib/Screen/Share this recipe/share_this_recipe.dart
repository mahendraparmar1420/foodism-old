/// File Name : share_this_recipe.dart
/// Created by: Aatman Shah
/// Created Date : 29-AUGUST-2022
/// Purpose : for sharing recipes

import 'dart:io';

import 'package:dio/dio.dart';
// import 'package:external_path/external_path.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_share_me/flutter_share_me.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/getDate.dart';
import 'package:foodism/Utils/tab_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
// import 'package:social_share/social_share.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:whatsapp_share/whatsapp_share.dart';
// import 'package:whatsapp_share2/whatsapp_share2.dart';

import '../../Constraint/font_constraint.dart';
import '../../Constraint/string_constraint.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:flutter/services.dart';

// ShareThisRecipeBottomSheet({
//   required String image,
//   required String recipeOrEvent,
//   required String title,
//   required String slug,
// }) async {
//   Directory tempDir = await getTemporaryDirectory();
//   var filePath = await downloadFromDio("${StringConstraint.s3ImageURL}/${image[0] == "/" ? image.substring(1, image.length) : image}", path.toString());
//   // var appLink = Utils.appLink;
//   Share.shareFiles(['$filePath'],text: "https://foodism.xyz/${recipeOrEvent}/$slug");
//   // text: isDebate
//   //     ? "${IOStore().prefInstance.getString(KeyConstants.profileFirstName)} Share debate with you \nMotion :$motion \nSee more detail install app : $appLink"
//   //     : "${IOStore().prefInstance.getString(KeyConstants.profileFirstName)} Share $motion Profile with you \nSee more detail install app : $appLink");
// }
//
Future downloadFromDio(String url, String savePath) async {
  try {
    Response response = await Dio().get(
      url,
      options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          }),
    );
    File file = File(savePath);
    var raf = file.openSync(mode: FileMode.write);
    raf.writeFromSync(response.data);
    await raf.close();
    return file.path;
  } catch (e) {
    debugPrint(e.toString());
  }
}

ShareThisRecipeBottomSheet({
  required BuildContext context,
  required String image,
  required String recipeOrEvent,
  required String title,
  required String slug,
  required String time,
  required String id,
}) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        LoaderNotify loaderNotify = Provider.of<LoaderNotify>(context);
        // bool loader = false;
        // if (Provider.of<LoaderNotify>(context, listen: true).value == true) {
        //   WidgetsBinding.instance.addPostFrameCallback((_) {
        //     Provider.of<LoaderNotify>(context, listen: false)
        //         .loaderValue(false);
        //   });
        // }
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
                        "Share this ${recipeOrEvent}",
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
                            // Provider.of<LoaderNotify>(context, listen: false)
                            //     .toggleIconState();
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
                                  child: ViewImage(url: image))),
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
                                    title,
                                    maxLines: 2,
                                    style: TextStyle(
                                        fontFamily: AppFont.loraRegular,
                                        fontSize: size.width * 0.05,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                                Text(time == "" ? "" : getDate(time),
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
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // InkWell(
                          //   onTap: () async {
                          //     // Directory tempDir = await getTemporaryDirectory();
                          //     // var path = "${tempDir.path}/share.png";
                          //     // print("::${path.toString()}::");
                          //
                          //     await createDirectoriesDaily();
                          //     final String path = await getPathToDownload();
                          //     var dir = Directory("$path/Optics CRM");
                          //     var pathImage = "${dir.path}/share.png";
                          //    var imagePath =  await downloadFromDio(
                          //         "${StringConstraint.s3ImageURL}/${image[0] == "/" ? image.substring(1, image.length) : image}",
                          //        pathImage.toString());
                          //
                          //
                          //     await WhatsappShare.shareFile(
                          //       text: 'https://foodism.xyz/${recipeOrEvent}/$slug',
                          //       phone: '911234567890',
                          //       filePath: [imagePath],
                          //     );
                          //
                          //
                          //     // await WhatsappShare.share(
                          //     //   text: 'Whatsapp share text',
                          //     //   linkUrl: 'https://flutter.dev/',
                          //     //   phone: '91xxxxxxxxxx',
                          //     // );
                          //     // try {
                          //     //   await WhatsappShare.shareFile(
                          //     //     text: 'Whatsapp share text',
                          //     //     phone: '91xxxxxxxxxx',
                          //     //     filePath: [imagePath],
                          //     //   );
                          //     // }
                          //     // on PlatformException catch (e) {
                          //     //   print(":${e.details}:");
                          //     //   print(":${e.message}:");
                          //     //   print(":${e.code}:");
                          //     //   print(":${e.stacktrace}:");
                          //     // }
                          //     // Share.shareFiles(['$path'],text: "https://foodism.xyz/${recipeOrEvent}/$slug");
                          //     // await flutterShareMe.shareToWhatsApp(
                          //     //     // imagePath: path,
                          //     //     msg: "Hello World",
                          //     //     // fileType: FileType.image
                          //     // );
                          //
                          //     // if (Platform.isAndroid) {
                          //     //   await launch(
                          //     //       "https://wa.me/?text= ${"https://foodism.xyz/${recipeOrEvent}/$slug"}");
                          //     // } else {
                          //     //   await launch("https://api.whatsapp.com/");
                          //     // }
                          //   },
                          //   child: Image.asset(
                          //     ImageConstraint.whatsapp,
                          //   ),
                          // ),
                          // InkWell(
                          //   onTap: () async {
                          //     Directory tempDir = await getTemporaryDirectory();
                          //     var path = "${tempDir.path}/.share.png";
                          //     // SocialShare.shareInstagramStory(path, "#ffffff",
                          //     //     "#000000", "https://deep-link-url");                              // if (Platform.isAndroid) {
                          //     //   await launch(
                          //     //       "https://facebook.com?text=https://foodism.xyz/${recipeOrEvent}/$slug");
                          //     // } else {
                          //     //   await launch("https://facebook.com");
                          //     // }
                          //   },
                          //   child: Image.asset(
                          //     ImageConstraint.faceBoook,
                          //   ),
                          // ),
                          // InkWell(
                          //   onTap: () async {
                          //     if (Platform.isAndroid) {
                          //       await launch(
                          //           "https://twitter.com/intent/tweet?text=https://foodism.xyz/${recipeOrEvent}/$slug");
                          //     } else {
                          //       await launch("https://twitter.com/");
                          //     }
                          //   },
                          //   child: Image.asset(
                          //     ImageConstraint.twitter,
                          //   ),
                          // ),
                          // InkWell(
                          //   onTap: () async {
                          //     if (Platform.isAndroid) {
                          //       await launch(
                          //           "https://linkedIn.com?text=https://foodism.xyz/${recipeOrEvent}/$slug");
                          //     } else {
                          //       await launch("https://linkdIn.com/");
                          //     }
                          //   },
                          //   child: Image.asset(
                          //     ImageConstraint.linkedIn,
                          //   ),
                          // ),
                          Provider.of<LoaderNotify>(context).value == true
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: Container(
                                    height: 25,
                                    width: 25,
                                    child: const CircularProgressIndicator(
                                      color: Colors.black,
                                    ),
                                  ),
                                )
                              : InkWell(
                                  onTap: () async {
                                    // if (Provider.of<LoaderNotify>(context,
                                    //             listen: false)
                                    //         .value ==
                                    //     true) {
                                    // Provider.of<LoaderNotify>(context, listen: false)
                                    //     .loaderValue(true);
                                    if (loaderNotify.value == false) {
                                      Provider.of<LoaderNotify>(context,
                                              listen: false)
                                          .toggleIconState();
                                      Directory tempDir =
                                          await getTemporaryDirectory();
                                      var path =
                                          "${tempDir.path}/${recipeOrEvent == "recipe" ? "Foodism-Recipe" : "Foodism-Event"}.png";
                                      var filePath = await downloadFromDio(
                                          "${StringConstraint.s3ImageURL}/${image[0] == "/" ? image.substring(1, image.length) : image}",
                                          path.toString());

                                      Share.shareFiles(['$filePath'],
                                          text:
                                              "Just found $title on Foodism, and I couldn't resist sharing it with you. Join the Foodism community - get the app now! \n \n${StringConstraint.sharePreFixURL}/${recipeOrEvent == "recipe" ? "recipe-details" : "event-details"}/${recipeOrEvent == "recipe" ? "$id" : "$slug"}");
                                      // Provider.of<LoaderNotify>(context, listen: false).toggleIconState();
                                      Provider.of<LoaderNotify>(context,
                                              listen: false)
                                          .toggleIconState();
                                    }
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
                              Flexible(
                                child: Text(
                                  recipeOrEvent == "recipe"
                                      ? title
                                      : StringConstraint.eventLink,
                                  style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ),
                              InkWell(
                                  onTap: () {
                                    Clipboard.setData(ClipboardData(
                                        text:
                                            "${StringConstraint.sharePreFixURL}/${recipeOrEvent == "recipe" ? "recipe-details" : "event-details"}/${recipeOrEvent == "recipe" ? "$id" : "$slug"}"));
                                    // text:
                                    //     "https://foodism.xyz/${recipeOrEvent}/$slug"));
                                    "Link Copied".showToast(context);
                                  },
                                  child: Icon(Icons.copy))
                            ],
                          ),
                          Flexible(
                            child: Text(
                                "${StringConstraint.sharePreFixURL}/${recipeOrEvent == "recipe" ? "recipe-details" : "event-details"}/${recipeOrEvent == "recipe" ? "$id" : "$slug"}",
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
