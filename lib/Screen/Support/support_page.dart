/// File Name : edit_profile.dart
/// Created by: Aatman Shah
/// Created Date : 25-AUGUST-2022
/// Purpose : for edit user profile
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Screen/Support/bloc/support_bloc.dart';
import 'package:foodism/Screen/Support/entity/support_request.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/buildRowWidget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mailto/mailto.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/buildRedButton.dart';
import '../../Utils/default_popup.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/tab_controller.dart';
import '../../main.dart';

class Support extends StatefulWidget {
  const Support({Key? key}) : super(key: key);

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> {
  TextEditingController subjectController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  String? image;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    listenForSupport();
  }

  SupportRequest supportRequest = SupportRequest();
  SupportBloc supportBloc = SupportBloc();

  listenForSupport() {
    supportBloc.supportState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          // supportRequestSubmittedBs();
          var a = await defaultPopup(context, StringConstraint.supportText);
          if (a == true) {
            AppUtils.instance.popScreen(context);
          }
          setState(() {});
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          } else {
            setState(() {
              value.data!.errors![0].message!.showToast(context);
            });
          }
        }
      }
      if (value.isError()) {
        if (value.error == DioErrorType.response) {
          print(true);
        }
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarShow.appBarShow(color: Colors.white),
      backgroundColor: AppColors.scaffoldBackGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///Appbar

            AppBarGlobal(size: size, appBarText: StringConstraint.support),

            Container(
                height: size.height,
                width: size.width,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15))),
                child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.03),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(StringConstraint.writeToUs,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: AppFont.latoRegular,
                                  fontSize: size.width * 0.05)),
                          SizedBox(
                            height: size.height * 0.03,
                          ),

                          ///Subject
                          TextField(
                            style: TextStyle(
                              fontFamily: AppFont.latoRegular,
                            ),
                            controller: subjectController,
                            decoration: InputDecoration(
                              hintText: StringConstraint.enterSubject,
                              hintStyle: TextStyle(
                                color: Colors.black45,
                                fontFamily: AppFont.latoRegular,
                              ),
                              labelText: StringConstraint.subject,
                              labelStyle: TextStyle(
                                color: AppColors.fontColor,
                                fontSize: size.width * 0.05,
                                fontFamily: AppFont.latoRegular,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.black45,
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.black45),
                              ),
                            ),
                            inputFormatters: [
                              NoLeadingSpaceFormatter(),
                              FilteringTextInputFormatter.deny(REGEX_EMOJI),
                            ],
                            onChanged: (value){
                              subjectController = TextEditingController(text: value.trim());
                            },
                            cursorColor: Colors.black,
                          ),
                          SizedBox(
                            height: size.height * 0.03,
                          ),

                          ///Description
                          Container(
                              // height: size.height * 0.08,
                              child: TextField(
                            style: TextStyle(
                              fontFamily: AppFont.latoRegular,
                            ),
                            maxLines: 3,
                            controller: descriptionController,
                            decoration: InputDecoration(
                              hintText: StringConstraint.enterDescription,
                              hintStyle: TextStyle(color: AppColors.fontColor),
                              labelText: StringConstraint.description,
                              labelStyle: TextStyle(
                                  color: Colors.black45,
                                  fontSize: size.width * 0.05),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.black45,
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.black45),
                              ),
                            ),
                                inputFormatters: [
                                  NoLeadingSpaceFormatter(),
                                  FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                ],
                                onChanged: (value){
                                  descriptionController = TextEditingController(text: value.trim());
                                },
                            cursorColor: Colors.black,
                          )),
                          SizedBox(
                            height: size.height * 0.05,
                          ),

                          ///Upload Screenshot
                          Text(StringConstraint.uploadScreenShot,
                              style: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontSize: size.width * 0.045)),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.02),
                            child: InkWell(
                              onTap: () async {
                                this.setState(() {});
                                await addImageFunction();
                              },
                              child: Container(
                                width: size.width * 0.25,
                                height: size.height * 0.12,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black12, width: 2),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                child: image == null
                                    ? Center(
                                        child: Icon(
                                        Icons.camera_alt,
                                        color: Colors.black45,
                                        size: size.width * 0.07,
                                      ))
                                    : Stack(
                                        children: [
                                          Container(
                                            height: size.height,
                                            width: size.width,
                                            child: ClipRRect(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10)),
                                                child: Image.file(
                                                  File(image.toString()),
                                                  fit: BoxFit.cover,
                                                )),
                                          ),
                                          Container(
                                            height: size.height,
                                            width: size.width,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    this.setState(() {
                                                      image = null;
                                                    });
                                                  },
                                                  child: Icon(
                                                    Icons.delete,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                              ),
                            ),
                          ),

                          ///Submit button
                          InkWell(
                            onTap: () {
                              supportRequest.subject =
                                  subjectController.text.toString();
                              supportRequest.description =
                                  descriptionController.text.toString();
                              supportRequest.image = image.toString();
                              if (subjectController.text.isEmpty) {
                                "Enter subject First!".showToast(context);
                              } else if (descriptionController.text.isEmpty) {
                                "Enter description first!".showToast(context);
                              } else if (image == null) {
                                "Upload screenshot first!".showToast(context);
                              } else {
                                print(
                                    "><><><><><><><><${supportRequest.toJson().toString()}");
                                supportBloc.supportDs(
                                    supportRequest: supportRequest);
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5))),
                              height: size.height * 0.055,
                              width: size.width * 0.28,
                              child: Center(
                                child: Text(
                                  StringConstraint.submit,
                                  style: TextStyle(
                                      fontFamily: AppFont.latoRegular,
                                      color: Colors.white,
                                      fontSize: size.width * 0.04),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.05,
                          ),

                          // ///Phone Number
                          // buildTwoColumnWidget(
                          //   size: size,
                          //   onTap: () {
                          //     // AppUtils.instance.pushScreen(context, BlockedScreen());
                          //   },
                          //   image: ImageConstraint.mobile,
                          //   text1: StringConstraint.phoneNumber,
                          //   text2: "+91 8238697455",
                          // ),
                          // SizedBox(
                          //   height: size.height * 0.02,
                          // ),

                          ///Email
                          buildTwoColumnWidget(
                            size: size,
                            onTap: () {
                              launchMailto();
                            },
                            image: ImageConstraint.email,
                            text1: StringConstraint.emailAddress,
                            text2: "help@foodism.xyz",
                          )
                        ])))
          ],
        ),
      ),
      floatingActionButton: (MediaQuery.of(context).viewInsets.bottom == 0.0)
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: AppColors.appRedColor,
              child: const Icon(Icons.add))
          : Container(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: (MediaQuery.of(context).viewInsets.bottom == 0.0)
          ? AnimatedBottomNavigation(iconList: StringListConstraint.iconList)
          : SizedBox.shrink(),
    );
  }

  getUserSelectedImage(ImageSource imageSource) async {
    try {
      ImagePicker _picker = ImagePicker();
      XFile? pickedFile = await _picker.pickImage(
          preferredCameraDevice: CameraDevice.rear,
          source: imageSource,
          maxHeight: 1080,
          maxWidth: 1080,
          imageQuality: 70);
      return pickedFile;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  addImageFunction() async {
    // var isGranted = await PermissionHandler().getStoragePermission();
    // if (isGranted == true) {
    XFile? imageData = await getUserSelectedImage(ImageSource.gallery);
    if (imageData != null) {
      // if(image[selectedIndex] == "") {
      this.setState(() {
        image = imageData.path;
      });
      // }
    } else {
      "Something Went Wrong".showToast(context);
    }
    // } else {
    //   "Please Provide Storage Permission".showToast(context);
    //   await PermissionHandler().getStoragePermission();
    // }
  }

  supportRequestSubmittedBs() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.035, vertical: size.height * 0.15),
              child: Container(
                  height: size.height * 0.6,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.035,
                        vertical: size.height * 0.025),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: size.height * 0.25,
                          width: size.width,
                          child: Image.asset(ImageConstraint.drawerFood),
                        ),
                        SizedBox(
                          height: size.height * 0.06,
                        ),
                        Text(
                          "Your support has been escalated. We apologize for the inconvenience. Thank you for your valuable feedback.",
                          style: TextStyle(
                              fontSize: size.width * 0.055,
                              fontWeight: FontWeight.bold,
                              color: Colors.black54,
                              fontFamily: AppFont.loraRegular),
                        ),
                        SizedBox(
                          height: size.height * 0.06,
                        ),
                        buildButton(
                            size: size,
                            widthSize: 0.4,
                            heightSize: 0.07,
                            fontSize: 0.05,
                            onTap: () {
                              Navigator.pop(context, true);
                            },
                            text: "Okay"),
                      ],
                    ),
                  )));
        });
  }

  launchMailto() async {
    final mailtoLink = Mailto(
      to: ['help@Foodism.xyz'],
      subject: '',
      body: '',
    );
    await launch('$mailtoLink');
  }
}
