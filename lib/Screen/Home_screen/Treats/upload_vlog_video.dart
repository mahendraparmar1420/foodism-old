import 'dart:io';

import 'package:better_video_player/better_video_player.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:geocoder/geocoder.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/appbar_global.dart';
import '../../../Utils/betterVideoPlayer_Viewer.dart';
import '../../../Utils/bottomsheet_header.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/noLeadingSpaceFormatter.dart';
import '../../../Utils/showImage.dart';
import '../../../Utils/tab_controller.dart';
import '../../../main.dart';
import '../../Add Recipe/model/bloc/upload_image_bloc.dart';
import '../../Add Recipe/model/entity/upload_image_response.dart';
import '../../Add Recipe/model/upload_file.dart';
import '../../Main Display/main_home.dart';
import 'model/bloc/upload_treat_bloc.dart';
import 'model/entity/treat_category_entity.dart';

class UploadVlogVideo extends StatefulWidget {
  const UploadVlogVideo({Key? key}) : super(key: key);

  @override
  State<UploadVlogVideo> createState() => _UploadVlogVideoState();
}

class _UploadVlogVideoState extends State<UploadVlogVideo> {
  FilePickerResult? result;
  String recipeCoverImage = "";
  File? fileImage;
  String imageName = "";
  String videoName = "";
  String videoURL = "";
  String selectedVideoCategory = "";
  var cc = "";
  bool isPLaying = false;

  // var locationMessage = "";
  bool addressShow = false;

  UploadVlogBloc uploadVlogBloc = UploadVlogBloc();

  UploadImageBloc uploadImageBloc = UploadImageBloc();
  UploadImageData uploadImageData = UploadImageData();

  @override
  void initState() {
    super.initState();
    Provider.of<UploadTreatController>(context, listen: false).uploadTreat =
        false;
    listenUploadImage();
    listenAddVlog();
  }

  /// listen Upload Image
  listenUploadImage() {
    print("X1");
    uploadImageBloc.uploadImageState.listen((value) async {
      print("X2");
      if (value.isCompleted()) {
        print("X3");
        if (value.data!.success == true) {
          Provider.of<UploadTreatController>(context, listen: false)
              .changeUploadRecipe(true);
          print("X4");
          uploadImageData = value.data!.data!;
          if (uploadImageData.uploadURL != null) {
            print("X5");
            UploadFile uploadFile = UploadFile();
            print("X6");
            if (result != null) {
              Provider.of<UploadTreatController>(context, listen: false)
                  .changeProductTab(UploadTreatTabs.video);
              print("IF Condition");
              fileImage = File(videoURL);
            } else {
              print("Else");
              Provider.of<UploadTreatController>(context, listen: false)
                  .changeProductTab(UploadTreatTabs.coverPhoto);
              fileImage = File(recipeCoverImage);
            }
            print("X7");
            print("X8");
            print(uploadImageData.uploadURL);
            var a =
                await uploadFile.call(uploadImageData.uploadURL, fileImage!);
            if (a >= 200 || a < 300) {
              Provider.of<UploadTreatController>(navigatorKey.currentContext!,
                      listen: false)
                  .changeUploadRecipe(false);
            } else {
              Provider.of<UploadTreatController>(navigatorKey.currentContext!,
                      listen: false)
                  .changeUploadRecipe(false);
              StringConstraint.somethingWrong3
                  .showToast(navigatorKey.currentContext!);
            }
            print("X9");
          }
        } else {}
      }
      if (value.isError()) {
        print("X10");
      }
    });
  }

  /// Listen Add Vlog
  listenAddVlog() {
    uploadVlogBloc.uploadVlogState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          // var a = await eventIsNowUnderReviewBs();
          // if (a == true) {
          print("value is is is ${value.data!.message}");
          StringConstraint.treatUpload.showToast(context);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(2);
          AppUtils.instance
              .pushScreen(context, MainHomeScreen(), isRemoveUntil: true);
          // }
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.message == APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          } else {
            setState(() {
              value.data!.message!.showToast(context);
            });
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  void getCurrentLocation() async {
    var position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    var lastPosition = await Geolocator.getLastKnownPosition();
    print("EEEEEEEEE$position");
    final coordinates = new Coordinates(position.latitude, position.longitude);
    var addresses =
        await Geocoder.local.findAddressesFromCoordinates(coordinates);
    var first = addresses.first;
    print("qqwwqwqq${first.featureName} : ${first.addressLine}");
    setState(() {
      /// sub locality => prahlad nagar
      /// locality => Ahmedabad
      /// addressLine => full address
      locationController.text = "${first.subLocality} - ${first.locality}";
    });
  }

  late BetterVideoPlayerController controller;
  TextEditingController titleController = TextEditingController();
  TextEditingController shortDesController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  String info = "";
  String videoFilePath = "";
  final videoInfo = FlutterVideoInfo();

  @override
  void dispose() {
    super.dispose();
    if (result != null) {
      controller.pause();
      controller.dispose();
      controller.removeListener(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackGroundColor,
        body: Form(
          //key: formGlobalKey,
          child: Column(
            children: [
              AppBarGlobal(
                  size: size,
                  appBarText: StringConstraint.uploadVideo,
                  IconText: StringConstraint.close,
                  IconColor: false,
                  iconCheck: true),
              Expanded(
                child: AddVlogMain(size),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              new BoxShadow(
                color: Colors.black45,
                blurRadius: 1.5,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(
                top: size.height * 0.01,
                left: size.width * 0.04,
                right: size.width * 0.04,
                bottom: size.height * 0.03),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    // Provider.of<RecipeController>(context, listen: false)
                    //     .changeRecipeTab(2);
                    // AppUtils.instance
                    //     .pushScreen(context, MainHomeScreen(), isRemoveUntil: true);
                    //  AppUtils.instance.popScreen(context);
                  },
                  child: InkWell(
                    onTap: (){
                      AppUtils.instance.popScreen(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.appRedColor),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      height: size.height * 0.08,
                      width: size.width * 0.43,
                      child: Center(
                        child: Text(
                          StringConstraint.close,
                          style: TextStyle(
                              color: AppColors.appRedColor,
                              fontFamily: AppFont.latoRegular,
                              fontSize: size.width * 0.05),
                        ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (validationMessages(true) == true) {
                      ApiCalling();
                    } else {}
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: validationMessages(false) == true
                            ? AppColors.primaryColor
                            : AppColors.lightGrey,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    height: size.height * 0.08,
                    width: size.width * 0.43,
                    child: Center(
                      child: Text(
                        StringConstraint.submitSmall,
                        style: TextStyle(
                            color: validationMessages(false) == true
                                ? Colors.white
                                : Colors.black,
                            fontFamily: AppFont.latoRegular,
                            fontSize: size.width * 0.05),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ApiCalling() {
    uploadVlogBloc.uploadVlogDs(
        title: titleController.text,
        desc: shortDesController.text == "" ? "" : shortDesController.text,
        coverPhoto:
            "users/${getUserId()}/treat/" + recipeCoverImage.split("/").last,
        vlogType: "Video",
        vlogCategory: selectedVideoCategory,
        videoURL: "users/${getUserId()}/treat/videos/" + videoName,
        location: locationController.text == "" ? "" : locationController.text);
    listenAddVlog();
  }

  /// Main Widget
  Widget AddVlogMain(Size size) {
    return Container(
        decoration: ComponentConstraint.whiteDecoration,
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
            child: SingleChildScrollView(
              // reverse: true,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.015),

                  Container(
                    height: size.height * 0.08,
                    child: LayoutBuilder(builder: (context, constraint) {
                      return Container(
                        height: constraint.maxHeight,
                        child: Row(
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                    width: size.width * 0.18,
                                    height: size.height * 0.09,
                                    child: ShowImageProfile(getUserImage()))),
                            SizedBox(
                              width: size.width * 0.03,
                            ),
                            Flexible(
                              child: ProfileConstraint().profileNameWidget(
                                  size: size, text: getUserName()),
                            )
                          ],
                        ),
                      );
                    }),
                  ),

                  /// Video Title
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: TextFormField(
                        textCapitalization: TextCapitalization.sentences,
                        cursorColor: Colors.black,
                        style: ProfileConstraint.searchTextStyle(size),
                        controller: titleController,
                        inputFormatters: [
                          NoLeadingSpaceFormatter(),
                          FilteringTextInputFormatter.deny(REGEX_EMOJI),
                        ],
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Title",
                          hintStyle: ComponentConstraint.defaultHintTextStyle(),
                          filled: true,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.01),
                    child: Text(StringConstraint.shortDesc,
                        style: TextStyle(
                          color: AppColors.textFontColor1,
                          fontFamily: AppFont.latoSemiBold,
                          fontSize: size.width * 0.04,
                          // fontWeight: FontWeight.bold,
                          decorationColor: Colors.blue.withOpacity(0.30),
                        )),
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.01),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: TextFormField(
                        textCapitalization: TextCapitalization.sentences,
                        cursorColor: Colors.black,
                        style: ProfileConstraint.searchTextStyle(size),
                        keyboardType: TextInputType.multiline,
                        controller: shortDesController,
                        inputFormatters: [
                          NoLeadingSpaceFormatter(),
                          FilteringTextInputFormatter.deny(REGEX_EMOJI),
                        ],
                        maxLines: 3,
                        maxLength: 500,
                        decoration: InputDecoration(
                            filled: true,
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.black))),
                      ),
                    ),
                  ),

                  /// Show Loading Indicator When Upload Cover Image
                  Visibility(
                    visible: Provider.of<UploadTreatController>(context,
                                    listen: true)
                                .currentTreatTab ==
                            UploadTreatTabs.coverPhoto &&
                        Provider.of<UploadTreatController>(context,
                                    listen: true)
                                .uploadTreat ==
                            true,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.01),
                      child: Row(
                        children: [
                          CustomLoader(size: size.width * 0.02),
                          // CircularProgressIndicator(color: AppColors.primaryColor),
                          Expanded(
                            flex: 4,
                            child: Text(
                              StringConstraint.uploadInProgress,
                              style: ProfileConstraint.textFieldTextStyle(size),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                    child: Container(
                      width: size.width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey)),
                      child: recipeCoverImage == ""
                          ? InkWell(
                              onTap: () {
                                if (Provider.of<UploadTreatController>(context,
                                            listen: false)
                                        .uploadTreat ==
                                    true) {
                                  StringConstraint.waitSomeTime2
                                      .showToast(context);
                                } else {
                                  chooseFromGalleryOrCamera("cover");
                                }
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: size.height * 0.07),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.camera_alt_outlined,
                                        color: Colors.black),
                                    Text(
                                      StringConstraint.addCoverPhoto,
                                      style: TextStyle(
                                          fontFamily: AppFont.latoRegular,
                                          fontSize: size.width * 0.05),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(File(recipeCoverImage),
                                  fit: BoxFit.cover)),
                    ),
                  ),

                  recipeCoverImage == ""
                      ? Container()
                      : InkWell(
                          onTap: () {
                            if (Provider.of<UploadTreatController>(context,
                                        listen: false)
                                    .uploadTreat ==
                                true) {
                              StringConstraint.waitSometime.showToast(context);
                            } else {
                              setState(() {
                                recipeCoverImage = "";
                              });
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.delete,
                                color: Colors.grey,
                                size: size.width * 0.07,
                              ),
                            ],
                          ),
                        ),

                  /// video category
                  InkWell(
                    onTap: () {
                      showVideoCategory(
                          headerText: StringConstraint.videoCategories,
                          list: StringListConstraint.treatCategoryList);
                    },
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.005),
                      child: Container(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(StringConstraint.videoCategories,
                                  style: TextStyle(
                                    color: AppColors.textFontColor1,
                                    fontFamily: AppFont.latoSemiBold,
                                    fontSize: size.width * 0.04,
                                    // fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 3,
                                    decorationColor:
                                        Colors.blue.withOpacity(0.30),
                                  )),
                              Icon(Icons.edit_outlined),
                            ],
                          ),
                          Text(selectedVideoCategory,
                              style:
                                  ComponentConstraint.subHeaderTextStyle(size)),
                        ],
                      )),
                    ),
                  ),

                  /// Show Loading Indicator When Upload Video
                  Visibility(
                    visible: Provider.of<UploadTreatController>(context,
                                    listen: true)
                                .currentTreatTab ==
                            UploadTreatTabs.video &&
                        Provider.of<UploadTreatController>(context,
                                    listen: true)
                                .uploadTreat ==
                            true,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.01),
                      child: Row(
                        children: [
                          CustomLoader(size: size.width * 0.02),
                          // CircularProgressIndicator(color: AppColors.primaryColor),
                          Expanded(
                            flex: 4,
                            child: Text(
                              StringConstraint.uploadInProgress,
                              style: ProfileConstraint.textFieldTextStyle(size),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Video
                  result == null
                      ? InkWell(
                          onTap: () async {
                            if (Provider.of<UploadTreatController>(context,
                                        listen: false)
                                    .uploadTreat ==
                                true) {
                              StringConstraint.waitSomeTime2.showToast(context);
                            } else {
                              var appDir = (await getTemporaryDirectory()).path;
                              new Directory(appDir).delete(recursive: true);

                              result = await FilePicker.platform
                                  .pickFiles(type: FileType.video);

                              if (result != null) {
                                print(result!.files.single.size);
                                if (result!.files.single.size > 2147483648) {
                                  "Please Select Video Less than 2 GB"
                                      .showToast(context);
                                  result = null;
                                } else {
                                  String dir =
                                      path.dirname(result!.files.single.path!);
                                  String getName = result!.files.single.path!
                                      .split('/')
                                      .last
                                      .split('.')
                                      .last;
                                  String newPath = path.join(dir,
                                      "treat_${DateTime.now().microsecondsSinceEpoch}.${getName}");
                                  videoURL = newPath;
                                  videoName =
                                      "${newPath.toString().split("/").last}";
                                  File file = File(result!.files.single.path!);
                                  file.renameSync(newPath);
                                  print("Video name is ${videoName}");
                                  uploadImageBloc.uploadImageDs(
                                      key:
                                          "users/${getUserId()}/treat/videos/" +
                                              videoName,
                                      contentType: "video/mp4");

                                  print(
                                      "video url is ${"users/${getUserId()}/recipes/videos/" + videoName}");
                                }
                              } else {}
                              setState(() {});
                            }
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: size.height * 0.01,
                                bottom: size.height * 0.01),
                            child: Container(
                              width: size.width,
                              height: size.height * 0.2,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.grey)),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt_outlined,
                                      color: Colors.black),
                                  Text(StringConstraint.addFullVideo,
                                      style:
                                          ComponentConstraint.headerTextStyle(
                                              size))
                                ],
                              ),
                            ),
                          ),
                        )
                      : Container(),

                  result == null
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.only(
                              top: size.height * 0.02,
                              bottom: size.height * 0.01),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              height: size.height * 0.3,
                              width: size.width,
                              child: AspectRatio(
                                aspectRatio: 16.0 / 9.0,
                                child: BetterVideoPLayer(url: videoURL),
                              ),
                            ),
                          ),
                        ),

                  result == null
                      ? Container()
                      : InkWell(
                          onTap: () {
                            if (Provider.of<UploadTreatController>(context,
                                        listen: false)
                                    .uploadTreat ==
                                true) {
                              StringConstraint.waitSometime.showToast(context);
                            } else {
                              setState(() {
                                result = null;
                              });
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.delete,
                                color: Colors.grey,
                                size: size.width * 0.07,
                              ),
                            ],
                          ),
                        ),

                  /// location
                  // Padding(
                  //   padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                  //   child: InkWell(
                  //     onTap: () {
                  //       checkPermissionStatus();
                  //     },
                  //     child: Row(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Icon(Icons.location_on_outlined),
                  //         SizedBox(width: size.width * 0.02),
                  //         Expanded(
                  //           child: Text(
                  //             addressShow
                  //                 ? locationMessage
                  //                 : StringConstraint.location,
                  //             maxLines: 10,
                  //             style: TextStyle(
                  //                 color: AppColors.textFontColor1,
                  //                 fontFamily: AppFont.latoRegular),
                  //           ),
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  // ),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: TextFormField(
                        textCapitalization: TextCapitalization.sentences,
                        cursorColor: Colors.black,
                        style: ProfileConstraint.searchTextStyle(size),
                        controller: locationController,
                        inputFormatters: [
                          NoLeadingSpaceFormatter(),
                          FilteringTextInputFormatter.deny(REGEX_EMOJI),
                        ],
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.location_on_outlined,
                              color: Colors.black),
                          prefixIconColor: Colors.black,
                          suffixIcon: InkWell(
                              onTap: () {
                                checkPermissionStatus();
                              },
                              child: Icon(Icons.location_searching_outlined,
                                  color: Colors.black)),
                          border: InputBorder.none,
                          hintText: "Location",
                          hintStyle: ComponentConstraint.defaultHintTextStyle(),
                          filled: true,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.03),
                ],
              ),
            )));
  }

  /// Bottom Sheet Show Video Category
  showVideoCategory(
      {required String headerText, required List<TreatCategoryList> list}) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.35,
              decoration: ComponentConstraint.greyDecoration,
              child: Column(
                children: [
                  BottomSheetHeader(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    size: size,
                    text: headerText,
                  ),
                  Expanded(
                    child: Container(
                      decoration: ComponentConstraint.whiteDecoration,
                      child: ListView.builder(
                          shrinkWrap: true,
                          physics: BouncingScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                this.setState(() {
                                  if (headerText ==
                                      StringConstraint.videoCategories) {
                                    selectedVideoCategory =
                                        list[index].name.toString();
                                  }
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Navigator.pop(context);
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.04,
                                    vertical: size.height * 0.01),
                                child: Text(list[index].name.toString(),
                                    style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoRegular,
                                      fontWeight: FontWeight.w500,
                                    )),
                              ),
                            );
                          }),
                    ),
                  ),
                ],
              ),
            );
          });
        });
  }

  /// text field empty
  validationMessages(bool value) {
    ///title Name
    if (titleController.text.isEmpty) {
      value == true ? StringConstraint.enterVlogTitle.showToast(context) : "";
      return false;
    }

    ///Cover Image
    else if (recipeCoverImage == "") {
      value == true ? StringConstraint.addCoverPhoto.showToast(context) : "";

      return false;
    }

    ///Recipe Description
    else if (shortDesController.text.isEmpty) {
      value == true ? StringConstraint.enterVlogDesc.showToast(context) : "";

      return false;
    }

    /// video category
    else if (selectedVideoCategory == "") {
      value == true
          ? StringConstraint.selectVideoCategory.showToast(context)
          : "";
      return false;
    }

    /// video show
    else if (result == null) {
      value == true ? StringConstraint.selectVideo.showToast(context) : "";
      return false;
    } else if (Provider.of<UploadTreatController>(context, listen: false)
            .uploadTreat ==
        true) {
      value == true ? StringConstraint.uploadInProgress.showToast(context) : "";
      return false;
    }
    return true;
  }

  ///Image Or Gallery Bottom Sheet
  chooseFromGalleryOrCamera(String pass) {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.23,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: Column(
                  children: [
                    BottomSheetHeader(
                      text: StringConstraint.chooseFrom,
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      showFilterIcon: false,
                    ),
                    Container(
                      height: size.height,
                      width: size.width,
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              if (pass == "cover") {
                                addImageFunction(0, "cover");
                                AppUtils.instance.popScreen(context);
                              } else if (pass == "list") {
                                addImageFunction(0, "list");
                                AppUtils.instance.popScreen(context);
                              }
                            },
                            child: Container(
                              height: size.height * 0.05,
                              width: size.width * 0.33,
                              child: ListTile(
                                title: Icon(
                                  Icons.photo_outlined,
                                  size: size.width * 0.075,
                                  color: Colors.black,
                                ),
                                trailing: Text(
                                  StringConstraint.gallery,
                                  style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoRegular,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          InkWell(
                            onTap: () {
                              if (pass == "cover") {
                                addImageFunction(1, "cover");
                                AppUtils.instance.popScreen(context);
                              } else if (pass == "list") {
                                addImageFunction(1, "list");
                                AppUtils.instance.popScreen(context);
                              }
                            },
                            child: Container(
                              height: size.height * 0.05,
                              width: size.width * 0.345,
                              child: ListTile(
                                title: Icon(Icons.camera_alt_outlined,
                                    size: size.width * 0.075,
                                    color: Colors.black),
                                trailing: Text(StringConstraint.camera,
                                    style: TextStyle(
                                        fontSize: size.width * 0.045,
                                        fontFamily: AppFont.latoRegular,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          });
        });
  }

  addImageFunction(int i, String add) async {
    try {
      if (i == 0) {
        print("x1");
        CroppedFile imageData = await getUserSelectedImage(ImageSource.gallery);
        print("x2");

        if (imageData != null) {
          print("x3");

          if (add == "cover") {
            print("x4");

            this.setState(() {
              print("x5");

              recipeCoverImage = imageData.path;
              print("x6");

              imageName = recipeCoverImage.split("/").last;
              print("x7");

              uploadImageBloc.uploadImageDs(
                  key: "users/${getUserId()}/treat/" + imageName,
                  contentType: "image/png");
              print(
                  "image url is ${"users/${getUserId()}/treat/" + imageName}");
            });
          }
        } else {
          "Something Went Wrong".showToast(context);
          print("x8");
        }
      } else if (i == 1) {
        print("x9");

        CroppedFile imageData = await getUserSelectedImage(ImageSource.camera);
        print("x10");

        if (imageData != null) {
          print("x11");

          if (add == "cover") {
            print("x12");

            this.setState(() {
              print("x13");

              recipeCoverImage = imageData.path;
              print("x14");

              imageName = recipeCoverImage.split("/").last;
              print("x5");

              print(
                  "image url is ${"users/${getUserId()}/treat/" + imageName}");
              uploadImageBloc.uploadImageDs(
                  key: "users/${getUserId()}/treat/" + imageName,
                  contentType: "image/png");
            });
          } else {
            "Something Went Wrong".showToast(context);
          }
        }
      }
    } catch (e) {
      "Something Went Wrong".showToast(context);
      debugPrint(e.toString());
    }
  }

  getUserSelectedImage(ImageSource imageSource) async {
    try {
      final ImagePicker _picker = ImagePicker();
      final pickedFile =
          await _picker.pickImage(source: imageSource, imageQuality: 100);
      CroppedFile? _croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile!.path,
        compressFormat: ImageCompressFormat.png,
        cropStyle: CropStyle.rectangle,
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Crop Your Image',
              toolbarColor: AppColors.lightGrey,
              toolbarWidgetColor: Colors.black,
              initAspectRatio: CropAspectRatioPreset.ratio16x9),
          IOSUiSettings(
            title: 'Crop Your Image',
          )
        ],
      );
      return _croppedFile;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void checkPermissionStatus() async {
    LocationPermission permission;

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location Permissions are denied');
      }
    } else {
      getCurrentLocation();
      setState(() {
        addressShow = true;
      });
    }
    print(permission);
    // final GeolocatorPlatform _geolocatorPlatform = GeolocatorPlatform.instance;
    // final status2 = await _geolocatorPlatform.getLocationAccuracy();
    // bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    // var status = await Permission.accessMediaLocation.status;
    // if (status != PermissionStatus.granted) {
    // //  "First grant the location permission!".showToast(context);
    //    Geolocator.openAppSettings();
    // } else {
    //
    // }
  }
}
