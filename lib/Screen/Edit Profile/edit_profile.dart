/// File Name : edit_profile.dart
/// Created by: Aatman Shah
/// Created Date : 25-AUGUST-2022
/// Purpose : for edit user profile
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Edit%20Profile/model/bloc/editprofile_bloc.dart';
import 'package:foodism/Screen/Edit%20Profile/model/bloc/my_image_delete_bloc.dart';
import 'package:foodism/Screen/Edit%20Profile/model/bloc/my_image_update_bloc.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_request.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_response.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_delete_request.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_delete_response.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_request.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/diet_category_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/language_response.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/bottomsheet_header.dart';
import 'package:foodism/Utils/buildRedButton.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/default_popup.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/no_data_found.dart';
import '../../Utils/showImage.dart';
import '../../internet_checker.dart';
import '../../main.dart';
import '../Account/model/bloc/me_bloc.dart';
import '../Account/model/entity/me_response.dart';
import '../Account/model/state/me_state.dart';
import '../City/city_screen.dart';
import '../City/entity/city_response.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Intro/Profile/account_intro.dart';
import '../Login/login_screen.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  TextEditingController nameController = TextEditingController();
  TextEditingController handleController = TextEditingController();
  TextEditingController aboutController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  TextEditingController languageController = TextEditingController();
  TextEditingController dietController = TextEditingController();
  TextEditingController cuisineController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  bool maleColor = false;
  bool femaleColor = false;
  bool notToSayColor = false;

  bool selectedLanguage = false;

  bool selectedCuisine = false;

  bool selectedDiet = false;

  List<String> image = [];
  int selectedIndex = 0;
  List<String> banner = [];
  List<String> cuisinesList = [];

  final editProfileBloc = EditProfileBloc();
  var request = EditProfileRequest();
  EditProfileData editProfileData = EditProfileData();

  MeData profileData = MeData();
  MeBloc meBloc = MeBloc();

  CityData cityData = CityData();
  DietCategoryList dietCategoryList = DietCategoryList();
  List<CuisinesPreferenceList> cuisinesPreferenceList = [];
  LanguageData languageData = LanguageData();

  /// Update Image Request
  MyImageUpdateRequest myImageUpdateRequest = MyImageUpdateRequest();
  MyImageUpdateBloc myImageUpdateBloc = MyImageUpdateBloc();
  MyImageUpdateResponse myImageUpdateResponse = MyImageUpdateResponse();

  /// Delete Image Request
  MyImageDeleteRequest myImageDeleteRequest = MyImageDeleteRequest();
  MyImageDeleteBloc myImageDeleteBloc = MyImageDeleteBloc();
  MyImageDeleteResponse myImageDeleteResponse = MyImageDeleteResponse();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDataAll();
    listenForEditProfile();
  }

  getDataAll() async {
    if (await statusChecker() == InternetConnectionStatus.connected) {
      meBloc.me();
      listenForViewProfile();
      listenForUpdateImageProfile();
    } else {
      noInternetNavigator(context);
    }
  }

  listenForViewProfile() {
    meBloc.meState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          profileData = value.data!.data!;
          nameController.text =
              profileData.name == null ? "" : profileData.name.toString();
          handleController.text = profileData.handler.toString() == "null"
              ? ""
              : profileData.handler.toString();
          aboutController.text = profileData.about.toString() == "null"
              ? ""
              : profileData.about.toString();
          dateOfBirthController.text = gettingDateSet(profileData.dateOfBirth!);
          cityController.text = profileData.city!.name.toString();

          dietCategoryList.name = profileData.foodPreference == null
              ? ""
              : profileData.foodPreference!.name.toString();

          cityData.name = profileData.city!.name.toString();
          cityData = CityData(
              name: profileData.city!.name.toString(),
              state: profileData.city!.state.toString(),
              id: profileData.city!.id);

          languageController.text = profileData.language!.name.toString();
          languageData = LanguageData(
              name: profileData.language!.name.toString(),
              id: profileData.language!.id,
              isoCode: profileData.language!.isoCode.toString());

          dietController.text = profileData.foodPreference!.name.toString();
          dietCategoryList = DietCategoryList(
              id: profileData.foodPreference!.id,
              name: profileData.foodPreference!.name.toString());

          for (int i = 0; i < profileData.cuisinePreference!.length; i++) {
            cuisinesList.add(profileData.cuisinePreference![i].name.toString());
          }
          var a = cuisinesList.toString().split("]").first;
          var showCuisines = a.toString().split("[").last;
          cuisineController.text = showCuisines.toString();
          for (int i = 0; i < profileData.cuisinePreference!.length; i++) {
            cuisinesPreferenceList.add(CuisinesPreferenceList(
                name: profileData.cuisinePreference![i].name.toString(),
                id: profileData.cuisinePreference![i].id,
                status: profileData.cuisinePreference![i].status));
          }

          if (profileData.gender == "male") {
            setState(() {
              maleColor = true;
            });
          } else if (profileData.gender == "female") {
            setState(() {
              femaleColor = true;
            });
          } else if (profileData.gender == "prefer not to say") {
            setState(() {
              notToSayColor = true;
            });
          }
          if (mounted) {
            setState(() {});
          }
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  listenForUpdateImageProfile() {
    myImageUpdateBloc.editProfileImageState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          List<MeImages> images = [];
          for (int i = 0; i < value.data!.data!.images!.length; i++) {
            var a = MeImages(
              createdAt: value.data!.data!.images![i].createdAt,
              frontUsersId: value.data!.data!.images![i].frontUsersId,
              id: value.data!.data!.images![i].id,
              imagePath: value.data!.data!.images![i].imagePath,
              useCase: value.data!.data!.images![i].useCase,
            );
            images.add(a);
            SharedPref.localStorage.setString(
                SharedPrefConstraint.userImage,
                value.data!.data!.images!.isEmpty
                    ? ""
                    : value.data!.data!.images![0].imagePath.toString());
          }
          profileData.images = images;
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
            AppUtils.instance
                .pushScreen(context, const LoginScreen(), isRemoveUntil: true);
          }
        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  listenForDeleteImageProfile(int index) {
    myImageDeleteBloc.deleteProfileImageState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          profileData.images!.removeAt(index);
          SharedPref.localStorage.setString(
              SharedPrefConstraint.userImage,
              profileData.images!.isEmpty
                  ? ""
                  : profileData.images![0].imagePath.toString());
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
            AppUtils.instance
                .pushScreen(context, const LoginScreen(), isRemoveUntil: true);
          }
        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  listenForEditProfile() {
    editProfileBloc.editProfileState.listen((value) async {
      if (value.isCompleted()) {
        if (editProfileData != null) {
          editProfileData = value.data!.data!;
          SharedPref.localStorage.setString(
              SharedPrefConstraint.userName, nameController.text.toString());
          SharedPref.localStorage.setString(SharedPrefConstraint.userHandler,
              handleController.text.toString());

          // var a = await profileUpdatedSuccessfullyBs();
          await defaultPopup(context, StringConstraint.profileSubmitSuccess);
          // print("Hello ::::::::::::::$a");
          // if (a == true) {
          //   AppUtils.instance.popScreen(context);
          // }
          setState(() {});
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
            AppUtils.instance
                .pushScreen(context, const LoginScreen(), isRemoveUntil: true);
          }
        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        appBar: buildAppBar(
            name: StringConstraint.editProfile,
            context: context,
            size: size,
            backGroundColor: AppColors.scaffoldBackGroundColor,
            textColor: AppColors.appBarBlackText),
        // appBar: AppBarShow.appBarShow(color: Colors.white),
        // backgroundColor: AppColors.scaffoldBackGroundColor,
        body: Container(
            decoration: ComponentConstraint.whiteDecoration,
            child: _widgetMain(size)),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 1.5,
              ),
            ],
          ),
          child: buildButton(
              size: size,
              widthSize: 0.95,
              heightSize: 0.08,
              fontSize: 0.06,
              onTap: () {
                validationAndEditProfileApiCall();
              },
              text: StringConstraint.save),
        ));
  }

  Widget _widgetMain(Size size) => StreamBuilder<MeState>(
      stream: meBloc.meState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return CustomLoader(size: size.width * 0.2);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return WidgetMain(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFound(size: size);
        }
        return WidgetMain(size);
      });

  Widget WidgetMain(Size size) {
    return Padding(
      padding: EdgeInsets.only(
          left: size.width * 0.04,
          right: size.width * 0.04,
          top: size.height * 0.03),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///Upload Profile photo
            Padding(
              padding: EdgeInsets.only(bottom: size.height * 0.01),
              child: Text(StringConstraint.uploadProfilePhotos,
                  style: ComponentConstraint.headerTextStyle(size)),
            ),

            profileData.id == null
                ? Container()
                : GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 1,
                            crossAxisSpacing: 18.0,
                            mainAxisSpacing: 18.0),
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.black38, width: 1),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
                        child: profileData.images!.isEmpty
                            ? InkWell(
                                onTap: () async {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                  await addImageFunction();
                                },
                                child: Center(
                                    child: Icon(
                                  Icons.camera_alt,
                                  color: Colors.black45,
                                  size: size.width * 0.07,
                                )),
                              )
                            : Stack(
                                children: [
                                  Container(
                                    height: size.height,
                                    width: size.width * 0.29,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: profileData.images!.length >=
                                                (index + 1)
                                            ? ShowImageProfile(profileData
                                                        .images![index]
                                                        .imagePath ==
                                                    null
                                                ? ""
                                                : "${StringConstraint.s3ProfileURL}/${profileData.images![index].imagePath.toString()}")
                                            : Center(
                                                child: InkWell(
                                                onTap: () async {
                                                  setState(() {
                                                    selectedIndex = index;
                                                  });
                                                  await addImageFunction();
                                                },
                                                child: Icon(
                                                  Icons.camera_alt,
                                                  color: Colors.black45,
                                                  size: size.width * 0.07,
                                                ),
                                              )),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: size.height,
                                    width: size.width * 0.29,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            myImageDeleteRequest.id =
                                                profileData.images![index].id
                                                    .toString();
                                            myImageDeleteBloc.deleteProfileDs(
                                                myImageDeleteRequest:
                                                    myImageDeleteRequest);
                                            listenForDeleteImageProfile(index);
                                          },
                                          child: const Icon(
                                            Icons.delete,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                      );
                    },
                  ),

            ///Name
            TextField(
              controller: nameController,
              style: ProfileConstraint.searchTextStyle(size),
              decoration: InputDecoration(
                hintText: StringConstraint.enterYourName,
                hintStyle: const TextStyle(color: Colors.black45),
                labelText: StringConstraint.name,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black45,
                  ),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black45),
                ),
              ),
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),
              ],
              onChanged: (value) {
                nameController = TextEditingController(text: value.trim());
              },
              cursorColor: Colors.black,
            ),
            SizedBox(
              height: size.height * 0.03,
            ),

            ///Foodism Handle
            TextField(
              controller: handleController,
              style: ProfileConstraint.searchTextStyle(size),
              decoration: InputDecoration(
                hintText: StringConstraint.enterYourHandleName,
                hintStyle: const TextStyle(color: Colors.black45),
                labelText: StringConstraint.foodismHandle,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black45,
                  ),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black45),
                ),
              ),
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),
              ],
              onChanged: (value) {
                handleController = TextEditingController(text: value.trim());
              },
              cursorColor: Colors.black,
            ),
            SizedBox(
              height: size.height * 0.03,
            ),

            ///About
            Container(
                child: TextField(
              maxLines: 3,
              maxLength: 500,
              style: ProfileConstraint.searchTextStyle(size),
              controller: aboutController,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: StringConstraint.tellUsSomethingAboutYou,
                hintStyle: TextStyle(color: AppColors.fontColor),
                labelText: StringConstraint.about,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black45,
                  ),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black45),
                ),
              ),
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),
              ],
              onChanged: (value) {
                aboutController = TextEditingController(text: value.trim());
              },
              cursorColor: Colors.black,
            )),
            SizedBox(
              height: size.height * 0.025,
            ),

            ///Gender
            Text(
              StringConstraint.gender,
              style: ProfileConstraint.searchTextStyle(size),
            ),
            SizedBox(
              height: size.height * 0.015,
            ),
            Container(
              // width: size.width * 0.77,
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        maleColor = true;
                        femaleColor = false;
                        notToSayColor = false;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: maleColor
                                ? AppColors.appRedColor
                                : Colors.black12,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(17))),
                      // height: size.height * 0.05,
                      // width: size.width * 0.18,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.02,
                            vertical: size.height * 0.005),
                        child: Center(
                            child: Text(
                          StringConstraint.male,
                          style: ProfileConstraint.textFieldTextStyle(size),
                        )),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        femaleColor = true;
                        maleColor = false;
                        notToSayColor = false;
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: size.width * 0.02),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: femaleColor
                                  ? AppColors.appRedColor
                                  : Colors.black12,
                            ),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(17))),
                        // height: size.height * 0.05,
                        // width: size.width * 0.2,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.02,
                              vertical: size.height * 0.005),
                          child: Center(
                              child: Text(StringConstraint.female,
                                  style: ProfileConstraint.textFieldTextStyle(
                                      size))),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        notToSayColor = true;
                        femaleColor = false;
                        maleColor = false;
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: size.width * 0.02),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: notToSayColor
                                  ? AppColors.appRedColor
                                  : Colors.black12,
                            ),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(17))),
                        // height: size.height * 0.05,
                        // width: size.width * 0.32,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.02,
                              vertical: size.height * 0.005),
                          child: Center(
                              child: Text(
                            StringConstraint.preferNotToSay,
                            style: ProfileConstraint.textFieldTextStyle(size),
                          )),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: size.height * 0.03,
            ),

            ///Date Of Birth
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
//                 Container(
// // height: size.width * 0.13,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         width: size.width * 0.83,
//                         height: size.width * 0.15,
//                         child: DateTimePicker(
//                           style: ProfileConstraint.searchTextStyle(size),
//
//                           decoration: InputDecoration(
//                             border: InputBorder.none,
//                             labelText: StringConstraint.dateOfBirth,
//                             labelStyle: ProfileConstraint.searchHintTextStyle(size),
//                           ),
//                           type: DateTimePickerType.date,
//                           dateMask: 'yyyy/MM/dd',
//                           controller: dateOfBirthController,
//                           firstDate: DateTime(1970),
//                           lastDate: DateTime.now(),
//                           onChanged: (val) => print(val),
//                         ),
//                       ),
//                       Icon(
//                         Icons.keyboard_arrow_down_outlined,
//                         size: size.width * 0.09,
//                       )
//                     ],
//                   ),
//                 ),

                Container(
                  // width: size.width * 0.83,
                  height: size.width * 0.15,
                  child: TextField(
                    onTap: () {
                      _selectDate(context);
                    },
                    style: ProfileConstraint.searchTextStyle(size),
                    readOnly: true,
                    // cursorColor: AppColors.appbarColor,
                    controller: dateOfBirthController,
                    decoration: InputDecoration(
                      labelText: StringConstraint.dateOfBirth,
                      labelStyle: ProfileConstraint.searchHintTextStyle(size),

                      // fillColor: Colors.white,
                      //
                      // filled: true,

                      border: InputBorder.none,

                      // contentPadding:
                      // EdgeInsets.fromLTRB(
                      //     14, 0, 14, 14),
                    ),
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.black45),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: size.height * 0.04,
            ),

            ///City
            InkWell(
              onTap: () async {
                CityData value = await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const CityScreen()));
                setState(() {
                  cityData = CityData(
                      id: value.id, name: value.name, state: value.state);
                  cityController = TextEditingController(text: value.name);
                });
              },
              child: Container(
                child: TextField(
                  readOnly: true,
                  enabled: false,
                  controller: cityController,
                  style: ProfileConstraint.searchTextStyle(size),
                  decoration: InputDecoration(
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: size.width * 0.09,
                      color: Colors.black,
                    ),
                    labelText: StringConstraint.city,
                    labelStyle: ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black45,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black45),
                    ),
                  ),
                  cursorColor: Colors.black,
                ),
              ),
            ),

            SizedBox(
              height: size.height * 0.04,
            ),

            ///Preferred Language
            InkWell(
              onTap: () {
                preferredLanguageBottomSheet();
              },
              child: Container(
                child: TextField(
                  readOnly: true,
                  enabled: false,
                  controller: languageController,
                  style: ProfileConstraint.searchTextStyle(size),
                  decoration: InputDecoration(
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: size.width * 0.09,
                      color: Colors.black,
                    ),
                    labelText: StringConstraint.preferredLanguage,
                    labelStyle: ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black45,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black45),
                    ),
                  ),
                  cursorColor: Colors.black,
                ),
              ),
            ),
            SizedBox(
              height: size.height * 0.04,
            ),

            ///Diet Preferences
            InkWell(
              onTap: () {
                dietPreferenceBottomSheet();
              },
              child: Container(
                child: TextField(
                  enabled: false,
                  readOnly: true,
                  controller: dietController,
                  style: ProfileConstraint.searchTextStyle(size),
                  decoration: InputDecoration(
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: size.width * 0.09,
                      color: Colors.black,
                    ),
                    labelText: StringConstraint.dietPreference,
                    labelStyle: ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black45,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black45),
                    ),
                  ),
                  cursorColor: Colors.black,
                ),
              ),
            ),
            SizedBox(
              height: size.height * 0.04,
            ),

            ///Cuisine Preferences
            InkWell(
              onTap: () {
                cuisinePreferenceBottomSheet();
              },
              child: Container(
                child: TextField(
                  enabled: false,
                  readOnly: true,
                  controller: cuisineController,
                  style: ProfileConstraint.searchTextStyle(size),
                  decoration: InputDecoration(
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: size.width * 0.09,
                      color: Colors.black,
                    ),
                    labelText: StringConstraint.cuisinePreference,
                    labelStyle: ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black45,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black45),
                    ),
                  ),
                  cursorColor: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  preferredLanguageBottomSheet() {
    Size size = MediaQuery.of(context).size;
    return showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        backgroundColor: Colors.transparent,
        elevation: 10,
        builder: (BuildContext context) {
          // UDE : SizedBox instead of Container for whitespaces
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10)),
              ),
              height: size.height * 0.77,
              child: Column(
                children: [
                  BottomSheetHeader(
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      text: StringConstraint.preferredLanguage),
                  Container(
                      color: Colors.white,
                      height: size.height * 0.6,
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.02,
                          horizontal: size.width * 0.03),
                      child: GridView.builder(
                        itemCount: StringListConstraint.languageData.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.7,
                                crossAxisSpacing: 18.0,
                                mainAxisSpacing: 18.0),
                        itemBuilder: (BuildContext context, int index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                if (!languageData.name.toString().contains(
                                    StringListConstraint
                                        .languageData[index].name
                                        .toString())) {
                                  languageData =
                                      StringListConstraint.languageData[index];
                                } else {
                                  if (languageData.name.toString().contains(
                                      StringListConstraint
                                          .languageData[index].name
                                          .toString())) {}
                                }
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(11)),
                                  border:
                                      Border.all(color: AppColors.appRedColor)),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                      child: Container(
                                          width: size.width,
                                          height: size.height,
                                          child: ViewImage(
                                            url:
                                                "${StringListConstraint.languageData[index].langBgImage}",
                                          ))
                                      // Image.asset(
                                      //   StringListConstraint
                                      //       .languageData[index].id == 1 ? ImageConstraint.english : StringListConstraint
                                      //       .languageData[index].id == 5 ? ImageConstraint.gujarati : StringListConstraint
                                      //       .languageData[index].id == 4 ? ImageConstraint.hindi : StringListConstraint
                                      //       .languageData[index].id == 9 ? ImageConstraint.malyalam : StringListConstraint
                                      //       .languageData[index].id == 6 ? ImageConstraint.marathi : StringListConstraint
                                      //       .languageData[index].id == 10 ? ImageConstraint.punjabi : StringListConstraint
                                      //       .languageData[index].id == 7 ? ImageConstraint.tamil : StringListConstraint
                                      //       .languageData[index].id == 8 ? ImageConstraint.telugu : ImageConstraint.english,
                                      //   // languageImages[languageImages.length > index ? index :0 ],
                                      //   height: size.height,
                                      //   width: size.width,
                                      //   fit: BoxFit.fill,
                                      // ),

                                      ),
                                  Stack(children: [
                                    Container(
                                      height: size.height,
                                      width: size.width,
                                      decoration: const BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10)),
                                      ),
                                      child: Center(
                                          child: Text(
                                        StringListConstraint
                                            .languageData[index].name
                                            .toString(),
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: size.width * 0.05,
                                            fontFamily: AppFont.latoRegular),
                                      )),
                                    ),
                                    Visibility(
                                      visible: (languageData.name ==
                                              StringListConstraint
                                                  .languageData[index].name
                                                  .toString())
                                          ? true
                                          : false,
                                      child: Container(
                                        child: Icon(
                                          Icons.check_circle,
                                          color: AppColors.appRedColor,
                                        ),
                                      ),
                                    )
                                  ])
                                ],
                              ),
                            ),
                          );
                        },
                      )),
                  buildButton(
                      size: size,
                      widthSize: 0.95,
                      heightSize: 0.08,
                      fontSize: 0.06,
                      onTap: () {
                        AppUtils.instance.popScreen(context);
                        this.setState(() {
                          languageController =
                              TextEditingController(text: languageData.name);
                        });
                      },
                      text: StringConstraint.done),
                ],
              ),
            );
          });
        });
  }

  dietPreferenceBottomSheet() {
    Size size = MediaQuery.of(context).size;
    return showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        backgroundColor: Colors.transparent,
        elevation: 10,
        builder: (BuildContext context) {
          // UDE : SizedBox instead of Container for whitespaces
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10)),
              ),
              height: size.height * 0.77,
              child: Column(
                children: [
                  BottomSheetHeader(
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      text: StringConstraint.dietPreference),
                  Container(
                      color: Colors.white,
                      height: size.height * 0.6,
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.02,
                          horizontal: size.width * 0.03),
                      child: GridView.builder(
                        itemCount: StringListConstraint.dietCategory.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.7,
                                crossAxisSpacing: 18.0,
                                mainAxisSpacing: 18.0),
                        itemBuilder: (BuildContext context, int index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                if (!dietCategoryList.name.toString().contains(
                                    StringListConstraint
                                        .dietCategory[index].name
                                        .toString())) {
                                  // _selectedDiets.clear();
                                  // _selectedDiets.add(StringListConstraint.dietCategory[index].name.toString());
                                  dietCategoryList =
                                      StringListConstraint.dietCategory[index];
                                } else {
                                  if (dietCategoryList.name.toString().contains(
                                      StringListConstraint
                                          .dietCategory[index].name
                                          .toString())) {}
                                }
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  border:
                                      Border.all(color: AppColors.appRedColor)),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                      child: Container(
                                          width: size.width,
                                          height: size.height,
                                          child: ViewImage(
                                            url:
                                                "${StringListConstraint.dietCategory[index].foodBgImage}",
                                          ))
                                      // Image.asset(
                                      //   dietImages[dietImages.length > index ? index : 0],
                                      //   height: size.height,
                                      //   width: size.width,
                                      //   fit: BoxFit.fill,
                                      // ),
                                      ),
                                  Stack(children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10)),
                                      ),
                                      child: Center(
                                          child: Text(
                                        StringListConstraint
                                            .dietCategory[index].name
                                            .toString(),
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: size.width * 0.05,
                                            fontFamily: AppFont.latoRegular),
                                      )),
                                    ),
                                    Visibility(
                                      visible: (dietCategoryList.name ==
                                              StringListConstraint
                                                  .dietCategory[index].name
                                                  .toString())
                                          ? true
                                          : false,
                                      child: Container(
                                        child: Icon(
                                          Icons.check_circle,
                                          color: AppColors.appRedColor,
                                        ),
                                      ),
                                    )
                                  ])
                                ],
                              ),
                            ),
                          );
                        },
                      )),
                  buildButton(
                      size: size,
                      widthSize: 0.95,
                      heightSize: 0.08,
                      fontSize: 0.06,
                      onTap: () {
                        AppUtils.instance.popScreen(context);

                        // dietCategoryList  =  StringListConstraint.dietCategory[index];
                        this.setState(() {
                          dietController = TextEditingController(
                              text: dietCategoryList.name);
                        });
                      },
                      text: StringConstraint.done)
                ],
              ),
            );
          });
        });
  }

  cuisinePreferenceBottomSheet() {
    Size size = MediaQuery.of(context).size;
    return showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        backgroundColor: Colors.transparent,
        elevation: 10,
        builder: (BuildContext context) {
          // UDE : SizedBox instead of Container for whitespaces
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10)),
              ),
              height: size.height * 0.77,
              child: Column(
                children: [
                  BottomSheetHeader(
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      text: StringConstraint.cuisinePreference),
                  Container(
                      color: Colors.white,
                      height: size.height * 0.6,
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.02,
                          horizontal: size.width * 0.03),
                      child: GridView.builder(
                        itemCount: StringListConstraint.cuisinesType.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.7,
                                crossAxisSpacing: 18.0,
                                mainAxisSpacing: 18.0),
                        itemBuilder: (BuildContext context, int index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                if (cuisinesPreferenceList.every((element) =>
                                    element.id !=
                                    StringListConstraint
                                        .cuisinesType[index].id)) {
                                  print(
                                      ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${cuisinesPreferenceList.length}");
                                  cuisinesPreferenceList.add(
                                      StringListConstraint.cuisinesType[index]);
                                  print(
                                      "SDDDDDDDDDDDDDDDDDDDDDDDDDDD${cuisinesPreferenceList}");
                                } else {
                                  for (int i = 0;
                                      i < cuisinesPreferenceList.length;
                                      i++) {
                                    if (cuisinesPreferenceList[i].id ==
                                        StringListConstraint
                                            .cuisinesType[index].id) {
                                      cuisinesPreferenceList.removeAt(i);
                                    }
                                    if (mounted) {
                                      setState(() {});
                                    }
                                  }
                                }
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  border:
                                      Border.all(color: AppColors.appRedColor)),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                      child: Container(
                                          width: size.width,
                                          height: size.height,
                                          child: ViewImage(
                                            url:
                                                "${StringListConstraint.cuisinesType[index].cusineBgImage}",
                                          ))
                                      // Image.asset(
                                      //   cuisineImages.length > index ? cuisineImages[index] : ImageConstraint.cakes,
                                      //   height: size.height,
                                      //   width: size.width,
                                      //   fit: BoxFit.fill,
                                      // ),
                                      ),
                                  Stack(children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10)),
                                      ),
                                      child: Center(
                                          child: Text(
                                        StringListConstraint
                                            .cuisinesType[index].name
                                            .toString(),
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: size.width * 0.05,
                                            fontFamily: AppFont.latoRegular),
                                      )),
                                    ),
                                    Visibility(
                                      visible: cuisinesPreferenceList.every(
                                              (element) =>
                                                  element.id !=
                                                  StringListConstraint
                                                      .cuisinesType[index].id)
                                          ? false
                                          : true,
                                      child: Container(
                                        child: Icon(
                                          Icons.check_circle,
                                          color: AppColors.appRedColor,
                                        ),
                                      ),
                                    )
                                  ])
                                ],
                              ),
                            ),
                          );
                        },
                      )),
                  buildButton(
                      size: size,
                      widthSize: 0.95,
                      heightSize: 0.08,
                      fontSize: 0.06,
                      onTap: () {
                        AppUtils.instance.popScreen(context);
                        String data = "";
                        for (int i = 0;
                            i < cuisinesPreferenceList.length;
                            i++) {
                          data += "${cuisinesPreferenceList[i].name},";
                        }
                        print(data);
                        this.setState(() {
                          cuisineController = TextEditingController(
                              text: data.substring(0, data.length - 1));
                        });
                      },
                      text: StringConstraint.done)
                ],
              ),
            );
          });
        });
  }

  getUserSelectedImage(ImageSource imageSource) async {
    try {
      ImagePicker _picker = ImagePicker();
      final pickedFile = await _picker.pickImage(
          source: imageSource,
          maxHeight: 1080,
          maxWidth: 1080,
          imageQuality: 70);
      CroppedFile? _croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile!.path,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        compressFormat: ImageCompressFormat.png,
        cropStyle: CropStyle.rectangle,
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
        ],
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Crop Your Image',
              toolbarColor: AppColors.lightGrey,
              toolbarWidgetColor: Colors.black,
              lockAspectRatio: true,
              initAspectRatio: CropAspectRatioPreset.square),
          IOSUiSettings(
            aspectRatioLockEnabled: false,
            aspectRatioLockDimensionSwapEnabled: false,
            title: 'Crop Your Image',
            // minimumAspectRatio: 16/9,
            showCancelConfirmationDialog: true,
          )
        ],
      );
      return _croppedFile;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  addImageFunction() async {
    CroppedFile? imageData = await getUserSelectedImage(ImageSource.gallery);
    if (imageData != null) {
      myImageUpdateRequest.flag = "profile";
      myImageUpdateRequest.image = await MultipartFile.fromFile(imageData.path,
          filename: "${DateTime.now().microsecondsSinceEpoch}.png");
      print(myImageUpdateRequest.toJson());
      myImageUpdateBloc.editProfileDs(
          myImageUpdateRequest: myImageUpdateRequest);
    } else {
      "Something Went Wrong".showToast(context);
    }
  }

  // profileUpdatedSuccessfullyBs() {
  //   return showModalBottomSheet(
  //       isScrollControlled: true,
  //       backgroundColor: Colors.transparent,
  //       context: context,
  //       builder: (context) {
  //         Size size = MediaQuery.of(context).size;
  //         return Padding(
  //             padding: EdgeInsets.symmetric(
  //                 horizontal: size.width * 0.035, vertical: size.height * 0.15),
  //             child: Container(
  //                 height: size.height * 0.6,
  //                 decoration: BoxDecoration(
  //                     color: Colors.white,
  //                     borderRadius: BorderRadius.all(Radius.circular(15))),
  //                 child: Padding(
  //                   padding: EdgeInsets.symmetric(
  //                       horizontal: size.width * 0.035,
  //                       vertical: size.height * 0.025),
  //                   child: Column(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       Container(
  //                         height: size.height * 0.25,
  //                         width: size.width,
  //                         child: Image.asset(ImageConstraint.drawerFood),
  //                       ),
  //                       SizedBox(
  //                         height: size.height * 0.06,
  //                       ),
  //                       Text(
  //                         "Profile updated successfully !",
  //                         style: TextStyle(
  //                             fontSize: size.width * 0.055,
  //                             fontWeight: FontWeight.bold,
  //                             color: Colors.black54,
  //                             fontFamily: AppFont.loraRegular),
  //                       ),
  //                       SizedBox(
  //                         height: size.height * 0.06,
  //                       ),
  //                       buildButton(
  //                           size: size,
  //                           widthSize: 0.4,
  //                           heightSize: 0.07,
  //                           fontSize: 0.06,
  //                           onTap: () {
  //                             AppUtils.instance.pushScreen(context, MainHomeScreen(),isRemoveUntil: true);                            },
  //                           text: StringConstraint.okay),
  //                     ],
  //                   ),
  //                 )));
  //       });
  // }

  validationAndEditProfileApiCall() async {
    request.name = nameController.text.toString();
    request.handler = handleController.text.toString();
    request.about = aboutController.text.toString();
    request.dateOfBirth = satedDate(dateOfBirthController.text);
    request.gender = maleColor
        ? "male"
        : femaleColor
            ? "female"
            : notToSayColor
                ? "preferNotToSay"
                : "";
    request.cityId = cityData.id.toString();
    String data1 = "";
    for (int i = 0; i < cuisinesPreferenceList.length; i++) {
      data1 += "${cuisinesPreferenceList[i].id.toString()},";
      request.cuisinePreference = data1.substring(0, data1.length - 1);
    }
    request.languageId = languageData.id.toString();
    request.foodPreferenceId = dietCategoryList.id.toString();
    if (await statusChecker() == InternetConnectionStatus.connected) {
      if (nameController.text.isEmpty) {
        "Enter name first!".showToast(context);
      } else if (handleController.text.isEmpty) {
        "Enter foodism handle first!".showToast(context);
      } else if (aboutController.text.isEmpty) {
        "Add something in about field!".showToast(context);
      } else if (maleColor == false &&
          femaleColor == false &&
          notToSayColor == false) {
        "Please choose your gender!".showToast(context);
      } else if (dateOfBirthController.text.isEmpty) {
        "Add your date of birth!".showToast(context);
      } else if (cityController.text.isEmpty) {
        "Add your city first!".showToast(context);
      } else if (languageController.text.isEmpty) {
        "Please choose language first!".showToast(context);
      } else if (dietController.text.isEmpty) {
        "Please choose any diet first!".showToast(context);
      } else if (cuisineController.text.isEmpty) {
        "Please choose any cuisine first!".showToast(context);
      } else {
        print(request.toJson().toString());
        editProfileBloc.editProfileDs(editProfileRequest: request);
      }
    } else {
      noInternetNavigator(context);
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor, // <-- SEE HERE
              onPrimary: AppColors.lightGrey, // <-- SEE HERE
              onSurface: Colors.black, // <-- SEE HERE
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black,
                textStyle: TextStyle(
                    fontFamily: AppFont.latoRegular), // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 1)),
      firstDate: DateTime(1930),
      lastDate: DateTime.now().subtract(const Duration(days: 1)),
    );

    if (picked != null) {
      setState(() {
        dateOfBirthController.text = DateFormat('dd-MM-yyyy').format(picked);
        FocusManager.instance.primaryFocus?.unfocus();
      });
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
