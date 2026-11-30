/// File Name : host_event.dart
/// Created by: Aatman Shah
/// Created Date : 29-AUGUST-2022
/// Purpose : for event hosting
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Host%20Events/bloc/host_event_bloc.dart';
import 'package:foodism/Screen/Host%20Events/entity/host_event_response.dart';
import 'package:foodism/Screen/Host%20Events/state/host_event_state.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/button_ui.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/bottomsheet_header.dart';
import '../../Utils/buildRedButton.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/default_popup.dart';
import '../../Utils/getLanguageName.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/showImage.dart';
import '../../Utils/tab_controller.dart';
import '../../main.dart';
import '../City/city_screen.dart';
import '../City/entity/city_response.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Home_screen/Filter/model/entity/language_response.dart';
import 'entity/host_event_request.dart';

class HostEvent extends StatefulWidget {
  const HostEvent({Key? key}) : super(key: key);

  @override
  State<HostEvent> createState() => _HostEventState();
}

class _HostEventState extends State<HostEvent> {
  GlobalKey<FormState> formGlobalKey = GlobalKey<FormState>();
  TextEditingController nameOfEventController = TextEditingController();
  TextEditingController eventTypeController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController addEventAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController addOnlineEventLinkController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  TextEditingController eventLanguageController = TextEditingController();
  TextEditingController aboutHostController = TextEditingController();
  TextEditingController tAndCController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();

  bool onlineAdditionalDetails = false;
  bool offlineAdditionalDetails = false;

  List<CroppedFile>? listGallery = [];
  CroppedFile? coverPhoto;

  CityData cityData = CityData();

  LanguageData languageData = LanguageData();

  bool additionalImageVisible = false;
  bool submitOn = false;

  final hostEventBloc = HostEventBloc();
  var request = HostEventRequest();
  HostEventData eventData = HostEventData();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  listenForHostEvent() {
    hostEventBloc.hostEventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          eventData = value.data!.data!;
          await defaultPopup(context, StringConstraint.eventSubmitSuccess);

          // var a = await eventIsNowUnderReviewBs();
          // if (a == true) {
          //   AppUtils.instance.popScreen(context);
          // }
          // if (mounted) {
          //   setState(() {});
          // }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          } else {
            if (value.data!.errors![0].field == "name") {
              StringConstraint.pleaseEnterUniqueName.showToast(context);
            } else {
              setState(() {
                value.data!.errors![0].message!.showToast(context);
              });
            }
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    print(endTimeController.text.toString());

    return Scaffold(
      appBar: buildAppBar(
          name: StringConstraint.hostEvents,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),

      // appBar: AppBarShow.appBarShow(color: Colors.white),
      // backgroundColor: AppColors.lightGrey,
      body: Form(
        key: formGlobalKey,
        child: _EventListWidget(size),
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
              InkWell(
                onTap: () {
                  print(
                      ":::::::::::  ${formGlobalKey.currentState!.validate()}");
                  if (coverPhoto != null) {
                    if (formGlobalKey.currentState!.validate()) {
                      if (startDateController.text == endDateController.text) {
                        if (startTimeController.text ==
                            endTimeController.text) {
                          "Start time and end time should not be same"
                              .showToast(context);
                        } else {
                          print("X!");
                          formGlobalKey.currentState!.save();
                          validationAndHostEventApiCall();
                        }
                      } else {
                        print("X2");
                        formGlobalKey.currentState!.save();
                        validationAndHostEventApiCall();
                      }
                    }
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: allTextFieldEmpty()
                          ? AppColors.appRedColor
                          : AppColors.lightGrey,
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  height: size.height * 0.08,
                  width: size.width * 0.43,
                  child: Center(
                    child: Text(
                      StringConstraint.submit,
                      style: TextStyle(
                          color:
                          allTextFieldEmpty() ? Colors.white : Colors.black,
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
    );
  }

  Widget _EventListWidget(Size size) => StreamBuilder<HostEventState>(
      stream: hostEventBloc.hostEventState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return CustomLoader(size: size.width * 0.2);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return EventListWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return EventListWidget(size);
        }
        return EventListWidget(size);
      });

  EventListWidget(Size size) {
    return Container(
      width: size.width,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04, vertical: size.height * 0.02),
          child:
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: EdgeInsets.only(bottom: size.height * 0.01),
              child: Container(
                height: size.height * 0.08,
                child: LayoutBuilder(builder: (context, constraint) {
                  return SizedBox(
                    height: constraint.maxHeight,
                    child: Row(
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              // width: constraint.maxWidth * 0.18,
                                height: constraint.maxHeight,
                                child: ShowImageProfile(getUserImage()))),
                        SizedBox(
                          width: constraint.maxWidth * 0.03,
                        ),
                        Flexible(
                          child: ProfileConstraint().profileNameWidget(
                              size: size,
                              text:
                              getUserName() == "null" ? "" : getUserName()),
                        )
                      ],
                    ),
                  );
                }),
              ),
            ),

            ///Name Of Event
            TextFormField(
              validator: (name) {
                if (name == null || name.isEmpty) {
                  return StringConstraint.pleaseEnterAName;
                }
                return null;
              },
              textCapitalization: TextCapitalization.sentences,
              style: ProfileConstraint.searchTextStyle(size),
              controller: nameOfEventController,
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),

              ],
              onChanged: (value){
                nameOfEventController = TextEditingController(text: value.trim());
              },

              decoration: InputDecoration(
                labelText: StringConstraint.nameOfEvent,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12, width: 1.5),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12, width: 1.5),
                ),
              ),
              cursorColor: Colors.black,
            ),
            SizedBox(
              height: size.height * 0.025,
            ),

            ///Add Cover Photo

            Padding(
              padding: EdgeInsets.only(top: size.height * 0.02),
              child: Container(
                  width: size.width,
                  // height: size.height * 0.28,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black38, width: 1),
                      borderRadius: BorderRadius.circular(10)),
                  child: coverPhoto == null
                      ? InkWell(
                    onTap: () {
                      chooseFromGalleryOrCamera("cover");
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.075),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.black,
                            size: size.width * 0.08,
                          ),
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
                      : Stack(children: [
                    Container(
                      width: size.width,
                      // height: size.height * 0.28,
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            File(coverPhoto!.path),
                            fit: BoxFit.cover,
                          )),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                                onTap: () {
                                  setState(() {
                                    coverPhoto = null;
                                  });
                                },
                                child: Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                ))
                          ],
                        )
                      ],
                    ),
                  ])),
            ),

            SizedBox(
              height: size.height * 0.01,
            ),
            Visibility(
              visible: coverPhoto == null,
              child: Text(
                StringConstraint.pleaseAddCoverPhoto,
                style: TextStyle(
                    color: Colors.red.shade700, fontSize: size.width * 0.031),
              ),
            ),
            SizedBox(
              height: size.height * 0.025,
            ),

            listGallery!.isNotEmpty
                ? Container(
              height: size.height * 0.14,
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: listGallery!.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1,
                  crossAxisSpacing: 18.0,
                  mainAxisSpacing: 18.0,
                ),
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.file(
                          File(listGallery![index].path),
                          width: size.width,
                          height: size.height,
                          fit: BoxFit.cover,
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Container(
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                                stops: [0.85, 0.95],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Colors.black26],
                              )),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                      onTap: () {
                                        setState(() {
                                          listGallery!.removeAt(index);
                                        });
                                      },
                                      child: Icon(
                                        Icons.delete,
                                        color: Colors.white,
                                      ))
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            )
                : Container(),

            ///Add More Image
            listGallery!.length > 2
                ? SizedBox()
                : ButtonUI(
              onTap: () {
                chooseFromGalleryOrCamera("list");
              },
              text: StringConstraint.addMoreImage,
              textColor: Colors.white,
              cardBackgroundColor: Colors.black,
              radius: 10,
              isIcon: false,
              width: size.width * 0.4,
            ),
            SizedBox(
              height: size.height * 0.03,
            ),

            ///Event Type
            InkWell(
              onTap: () {
                eventTypeBottomSheet();
              },
              child: Container(
                child: TextFormField(
                  validator: (eventType) {
                    if (eventType == null || eventType.isEmpty) {
                      return StringConstraint.pleaseEnterAEventType;
                    }
                    return null;
                  },
                  enabled: false,
                  style: ProfileConstraint.searchTextStyle(size),
                  readOnly: true,
                  controller: eventTypeController,
                  decoration: InputDecoration(
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: size.width * 0.09,
                      color: Colors.black,
                    ),
                    labelText: StringConstraint.eventType,
                    labelStyle: ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black12,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                  cursorColor: Colors.black,
                  onTap: () {},
                ),
              ),
            ),
            offlineAdditionalDetails
                ? Column(
              children: [
                SizedBox(
                  height: size.height * 0.01,
                ),

                ///Add Event Address
                TextFormField(
                  validator: (eventAddress) {
                    if (offlineAdditionalDetails) {
                      if (eventAddress == null || eventAddress.isEmpty) {
                        return StringConstraint
                            .pleaseEnterAOfflineAddress;
                      }
                    }
                    return null;
                  },
                  inputFormatters: [
                    NoLeadingSpaceFormatter(),
                    FilteringTextInputFormatter.deny(REGEX_EMOJI),

                  ],
                  onChanged: (value){
                    addEventAddressController = TextEditingController(text: value.trim());
                  },
                  style: ProfileConstraint.searchTextStyle(size),
                  controller: addEventAddressController,
                  decoration: InputDecoration(
                    labelText: StringConstraint.addEventAddress,
                    labelStyle:
                    ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black12,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                  cursorColor: Colors.black,
                ),
                SizedBox(
                  height: size.height * 0.01,
                ),

                ///City
                InkWell(
                  onTap: () async {
                    CityData value = await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CityScreen()));
                    this.setState(() {
                      cityData = CityData(
                          id: value.id,
                          name: value.name,
                          state: value.state);
                      cityController =
                          TextEditingController(text: value.name);
                    });
                  },
                  child: Container(
                    child: TextFormField(
                      validator: (city) {
                        if (city == null || city.isEmpty) {
                          return StringConstraint.pleaseChooseYourCity;
                        }

                        return null;
                      },
                      style: ProfileConstraint.searchTextStyle(size),
                      enabled: false,
                      readOnly: true,
                      controller: cityController,
                      decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down_outlined,
                          size: size.width * 0.09,
                          color: Colors.black,
                        ),
                        labelText: StringConstraint.city,
                        labelStyle:
                        ProfileConstraint.searchHintTextStyle(size),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.black12,
                          ),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.black12),
                        ),
                      ),
                      cursorColor: Colors.black,
                      onTap: () async {},
                    ),
                  ),
                ),
              ],
            )
                : SizedBox(),

            onlineAdditionalDetails
                ? Column(
              children: [
                SizedBox(
                  height: size.height * 0.01,
                ),

                ///Add Online Event Link
                TextFormField(
                  validator: (eventLink) {
                    if (onlineAdditionalDetails) {
                      RegExp exp = RegExp(
                          r'^((?:.|\n)*?)((http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)?[a-z0-9]+([\-\.]{1}[a-z0-9]+)([-A-Z0-9.]+)(/[-A-Z0-9+&@#/%=~_|!:,.;]*)?(\?[A-Z0-9+&@#/%=~_|!:‌​,.;]*)?)');
                      if (!exp
                          .hasMatch(addOnlineEventLinkController.text)) {
                        return StringConstraint.pleaseEnterAOnlineLink;
                      }
                    }
                    return null;
                  },
                  inputFormatters: [
                    NoLeadingSpaceFormatter(),
                    FilteringTextInputFormatter.deny(REGEX_EMOJI),
                  ],
                  onChanged: (value){
                    addOnlineEventLinkController = TextEditingController(text: value.trim());
                  },
                  style: ProfileConstraint.searchTextStyle(size),
                  controller: addOnlineEventLinkController,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: StringConstraint.addOnlineEventLink,
                    labelStyle:
                    ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black12,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                  cursorColor: Colors.black,
                ),
              ],
            )
                : SizedBox(),

            SizedBox(
              height: size.height * 0.01,
            ),

            ///Description
            TextFormField(
              validator: (description) {
                if (description == null || description.isEmpty) {
                  return StringConstraint.pleaseEnterADescription;
                }
                return null;
              },
              textCapitalization: TextCapitalization.sentences,
              style: ProfileConstraint.searchTextStyle(size),
              maxLines: 2,
              controller: descriptionController,
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),

              ],
              onChanged: (value){
                descriptionController = TextEditingController(text: value.trim());
              },
              decoration: InputDecoration(
                labelText: StringConstraint.description,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black12,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12),
                ),
              ),
              cursorColor: Colors.black,
            ),

            SizedBox(
              height: size.height * 0.01,
            ),

            ///Start date
            Row(
              children: [
                Expanded(
                  child: Container(
                    width: size.width * 0.45,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  // width: size.width * 0.83,
                                  height: size.width * 0.15,
                                  child: TextField(
                                    onTap: () {
                                      _selectDate(context);
                                    },
                                    style: TextStyle(
                                        fontFamily: AppFont.latoRegular,
                                        color: Colors.black),
                                    readOnly: true,
                                    // cursorColor: AppColors.appbarColor,
                                    controller: startDateController,
                                    decoration: InputDecoration(
                                      labelText: "Start Date",
                                      labelStyle:
                                      ProfileConstraint.searchHintTextStyle(
                                          size),

                                      // fillColor: Colors.white,
                                      //
                                      // filled: true,
                                      prefixIcon: Icon(
                                        Icons.date_range,
                                        color: Colors.black54,
                                      ),
                                      border: InputBorder.none,

                                      // contentPadding:
                                      // EdgeInsets.fromLTRB(
                                      //     14, 0, 14, 14),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: size.width * 0.02,
                ),

                ///start time
                Container(
                  width: size.width * 0.45,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        // width: size.width * 0.83,
                        height: size.width * 0.15,
                        child: TextField(
                          onTap: () {
                            // if(startDateController.text.isNotEmpty) {
                            _endTime(context, startTimeController);
                            // }
                            // else{
                            //   "Select a Start Date".showToast(context);
                            //   FocusManager.instance.primaryFocus?.unfocus();
                            //
                            // }
                          },
                          style: TextStyle(
                              fontFamily: AppFont.latoRegular,
                              color: Colors.black),
                          readOnly: true,
                          // cursorColor: AppColors.appbarColor,
                          controller: startTimeController,
                          decoration: InputDecoration(
                            labelText: "Start Time",
                            labelStyle:
                            ProfileConstraint.searchHintTextStyle(size),

                            // fillColor: Colors.white,
                            //
                            // filled: true,
                            prefixIcon: Icon(
                              Icons.access_time,
                              color: Colors.black54,
                            ),
                            border: InputBorder.none,

                            // contentPadding:
                            // EdgeInsets.fromLTRB(
                            //     14, 0, 14, 14),
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Colors.black12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(
              height: size.height * 0.01,
            ),

            ///End Date
            Row(
              children: [
                Expanded(
                  child: Container(
                    width: size.width * 0.45,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  // width: size.width * 0.83,
                                  height: size.width * 0.15,
                                  child: TextField(
                                    onTap: () {
                                      if (startDateController.text.isNotEmpty) {
                                        _endDate(context);
                                      } else {
                                        "Select a Start Date"
                                            .showToast(context);
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      }
                                    },
                                    style: TextStyle(
                                        fontFamily: AppFont.latoRegular,
                                        color: Colors.black),
                                    readOnly: true,
                                    // cursorColor: AppColors.appbarColor,
                                    controller: endDateController,
                                    decoration: InputDecoration(
                                      labelText: "End Date",
                                      labelStyle:
                                      ProfileConstraint.searchHintTextStyle(
                                          size),

                                      // fillColor: Colors.white,
                                      //
                                      // filled: true,
                                      prefixIcon: Icon(
                                        Icons.date_range,
                                        color: Colors.black54,
                                      ),
                                      border: InputBorder.none,

                                      // contentPadding:
                                      // EdgeInsets.fromLTRB(
                                      //     14, 0, 14, 14),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: size.width * 0.02,
                ),

                ///End time
                Container(
                  width: size.width * 0.45,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: size.width * 0.83,
                        height: size.width * 0.15,
                        child: TextField(
                          onTap: () {
                            // if(startDateController.text.isNotEmpty) {
                            _endTime(context, endTimeController);
                            // }
                            // else{
                            //   "Select a Start Date".showToast(context);
                            //   FocusManager.instance.primaryFocus?.unfocus();
                            //
                            // }
                          },
                          style: TextStyle(
                              fontFamily: AppFont.latoRegular,
                              color: Colors.black),
                          readOnly: true,
                          // cursorColor: AppColors.appbarColor,
                          controller: endTimeController,
                          decoration: InputDecoration(
                            labelText: "End Time",
                            labelStyle:
                            ProfileConstraint.searchHintTextStyle(size),

                            // fillColor: Colors.white,
                            //
                            // filled: true,
                            prefixIcon: Icon(
                              Icons.access_time,
                              color: Colors.black54,
                            ),
                            border: InputBorder.none,

                            // contentPadding:
                            // EdgeInsets.fromLTRB(
                            //     14, 0, 14, 14),
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Colors.black12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(
              height: size.height * 0.01,
            ),

            ///Event Language
            InkWell(
              onTap: () {
                eventLanguageBottomSheet();
              },
              child: Container(
                child: TextFormField(
                  validator: (language) {
                    if (language == null || language.isEmpty) {
                      return StringConstraint.pleaseChooseEventLanguage;
                    }
                    return null;
                  },
                  style: ProfileConstraint.searchTextStyle(size),
                  readOnly: true,
                  enabled: false,
                  controller: eventLanguageController,
                  decoration: InputDecoration(
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: size.width * 0.09,
                      color: Colors.black,
                    ),
                    labelText: StringConstraint.eventLanguage,
                    labelStyle: ProfileConstraint.searchHintTextStyle(size),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black12,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                  cursorColor: Colors.black,
                  onTap: () {},
                ),
              ),
            ),

            SizedBox(
              height: size.height * 0.01,
            ),

            ///About Host
            TextFormField(
              validator: (about) {
                if (about == null || about.isEmpty) {
                  return StringConstraint.pleaseEnterAAboutHost;
                }
                return null;
              },
              textCapitalization: TextCapitalization.sentences,
              style: ProfileConstraint.searchTextStyle(size),
              maxLines: 2,
              controller: aboutHostController,
              decoration: InputDecoration(
                labelText: StringConstraint.aboutHost,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black12,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12),
                ),
              ),
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),

        ],
              onChanged: (value){
                aboutHostController = TextEditingController(text: value.trim());
              },
              cursorColor: Colors.black,
            ),

            SizedBox(
              height: size.height * 0.01,
            ),

            ///Terms & condition
            TextFormField(
              validator: (tAndC) {
                if (tAndC == null || tAndC.isEmpty) {
                  return StringConstraint.pleaseEnterATAndC;
                }
                return null;
              },
              textCapitalization: TextCapitalization.sentences,
              style: ProfileConstraint.searchTextStyle(size),
              maxLines: 2,
              controller: tAndCController,
              decoration: InputDecoration(
                labelText: StringConstraint.termsAndCondition,
                labelStyle: ProfileConstraint.searchHintTextStyle(size),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black12,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12),
                ),
              ),
              inputFormatters: [
                NoLeadingSpaceFormatter(),
                FilteringTextInputFormatter.deny(REGEX_EMOJI),
              ],
              onChanged: (value){
                tAndCController = TextEditingController(text: value.trim());
              },
              cursorColor: Colors.black,
            ),
          ]),
        ),
      ),
    );
  }

  eventTypeBottomSheet() {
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
                          text: StringConstraint.eventType,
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
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.04,
                                vertical: size.height * 0.03),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    this.setState(() {
                                      AppUtils.instance.popScreen(context);
                                      eventTypeController = TextEditingController(
                                          text: StringConstraint.onlineEvents);
                                      onlineAdditionalDetails = true;
                                      offlineAdditionalDetails = false;
                                    });
                                  },
                                  child: Text(
                                    StringConstraint.onlineEvents,
                                    style:
                                    ProfileConstraint.searchHintTextStyle(size),
                                  ),
                                ),
                                SizedBox(
                                  height: size.height * 0.025,
                                ),
                                InkWell(
                                  onTap: () {
                                    this.setState(() {
                                      AppUtils.instance.popScreen(context);
                                      eventTypeController = TextEditingController(
                                          text: StringConstraint.offlineEvents);
                                      offlineAdditionalDetails = true;
                                      onlineAdditionalDetails = false;
                                    });
                                  },
                                  child: Text(
                                    StringConstraint.offlineEvents,
                                    style:
                                    ProfileConstraint.searchHintTextStyle(size),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              });
        });
  }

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
      print("${_croppedFile!.path}:::::::::");
      return _croppedFile;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  addImageFunction(int i, String add) async {
    try {
      if (i == 0) {
        CroppedFile imageData = await getUserSelectedImage(ImageSource.gallery);
        if (imageData != null) {
          if (add == "cover") {
            this.setState(() {
              coverPhoto = imageData;
            });
          } else if (add == "list") {
            this.setState(() {
              listGallery!.add(imageData);
            });
          }
        } else {
          "Something Went Wrong".showToast(context);
        }
      } else if (i == 1) {
        CroppedFile imageData = await getUserSelectedImage(ImageSource.camera);
        if (imageData != null) {
          if (add == "cover") {
            this.setState(() {
              print(imageData);
              coverPhoto = imageData;
              print(coverPhoto);
            });
          } else if (add == "list") {
            this.setState(() {
              listGallery!.add(imageData);
            });
          }
        } else {
          "Something Went Wrong".showToast(context);
        }
      }
    } catch (e) {
      "Something Went Wrong".showToast(context);
    }
  }

  eventLanguageBottomSheet() {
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
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10)),
                  ),
                  height: size.height * 0.79,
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
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: size.height * 0.0023,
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
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                      border:
                                      Border.all(color: AppColors.appRedColor)),
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                          borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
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
                                          decoration: BoxDecoration(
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
                      Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.01,
                            horizontal: size.width * 0.04),
                        child: buildButton(
                            size: size,
                            widthSize: 0.95,
                            heightSize: 0.08,
                            fontSize: 0.06,
                            onTap: () {
                              AppUtils.instance.popScreen(context);

                              this.setState(() {
                                eventLanguageController =
                                    TextEditingController(text: languageData.name);
                              });
                            },
                            text: StringConstraint.done),
                      ),
                    ],
                  ),
                );
              });
        });
  }

  ///All field empty or not validation
  allTextFieldEmpty() {
    if (nameOfEventController.text.isEmpty) {
      return false;
    } else if (coverPhoto == null) {
      return false;
    } else if (eventTypeController.text.isEmpty) {
      return false;
    } else if (descriptionController.text.isEmpty) {
      return false;
    } else if (startDateController.text.isEmpty) {
      return false;
    } else if (startTimeController.text.isEmpty) {
      return false;
    } else if (endDateController.text.isEmpty) {
      return false;
    } else if (endTimeController.text.isEmpty) {
      return false;
    } else if (eventLanguageController.text.isEmpty) {
      return false;
    } else if (aboutHostController.text.isEmpty) {
      return false;
    } else if (tAndCController.text.isEmpty) {
      return false;
    } else if (onlineAdditionalDetails == true) {
      RegExp exp = RegExp(
          r'^((?:.|\n)*?)((http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)?[a-z0-9]+([\-\.]{1}[a-z0-9]+)([-A-Z0-9.]+)(/[-A-Z0-9+&@#/%=~_|!:,.;]*)?(\?[A-Z0-9+&@#/%=~_|!:‌​,.;]*)?)');
      // RegExp exp = RegExp(r'(?:(?:https?|ftp):\/\/)?[\w/\-?=%.]+\.[\w/\-?=%.]+');
      if (!exp.hasMatch(addOnlineEventLinkController.text)) {
        return false;
      }
    } else if (onlineAdditionalDetails == false) {
      if (addEventAddressController.text.isEmpty) {
        return false;
      } else if (cityData.id == null) {
        return false;
      }
    }
    return true;
  }

  validationAndHostEventApiCall() async {
    List<MultipartFile> images = [];
    images.add(await MultipartFile.fromFile(coverPhoto!.path,
        filename: "${DateTime.now().microsecondsSinceEpoch}.png"));
    for (int i = 0; i < listGallery!.length; i++) {
      images.add(await MultipartFile.fromFile(listGallery![i].path,
          filename: "${DateTime.now().microsecondsSinceEpoch}.png"));
    }

    request.name = nameOfEventController.text.toString();
    request.eventType =
    eventTypeController.text == "Online" ? "Online" : "Offline";
    request.description = descriptionController.text.toString();
    request.aboutHost = aboutHostController.text.toString();
    request.termsCondition = tAndCController.text.toString();
    request.onlineEventLink = addOnlineEventLinkController.text.toString();
    request.offlineEventAddress = addEventAddressController.text.toString();
    request.startDate =
    "${satedDate(startDateController.text)} ${startTimeController.text.toString()}:00";
    request.endDate =
    "${satedDate(endDateController.text)} ${endTimeController.text.toString()}:00";
    request.eventLanguage = languageData.id;
    request.eventLanguageType = translateData(languageData.id!.toInt());
    request.images = images;
    eventTypeController.text == "Offline Events"
        ? request.cityId = cityData.id.toString()
        : null;
    print(request.toJson());
    hostEventBloc.hostEventDs(hostEventRequest: request);
    listenForHostEvent();
  }

  // eventIsNowUnderReviewBs() {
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
  //                         "Your Event is now under review",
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
  //                           fontSize: 0.05,
  //                           onTap: () {
  //                             AppUtils.instance.pushReplacementWithDelay(
  //                                 context,
  //                                 enterPage: MainHomeScreen());
  //                           },
  //                           text: "Go To Home"),
  //                     ],
  //                   ),
  //                 )));
  //       });
  // }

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
            textTheme: TextTheme(
              bodyText2: TextStyle(color: Colors.black),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                textStyle: TextStyle(fontFamily: AppFont.latoRegular),
                primary: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 20),
    );

    if (picked != null) {
      setState(() {
        startDateController.text = DateFormat('dd-MM-yyyy').format(picked);
        FocusManager.instance.primaryFocus?.unfocus();
      });
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  Future<void> _endDate(BuildContext context) async {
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
                textStyle: TextStyle(fontFamily: AppFont.latoRegular),

                primary: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      firstDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      lastDate: DateTime(
          int.parse(startDateController.text.toString().substring(6, 10)) + 20),
    );

    if (picked != null) {
      setState(() {
        endDateController.text = DateFormat('dd-MM-yyyy').format(picked);
        FocusManager.instance.primaryFocus?.unfocus();
      });
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  Future<void> _endTime(
      BuildContext context, TextEditingController controller) async {
    final TimeOfDay? picked = await showTimePicker(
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
                textStyle: TextStyle(fontFamily: AppFont.latoRegular),

                primary: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialTime:
      TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute),
    );

    if (picked != null) {
      setState(() {
        controller.text =
        "${picked.hour.toString().length == 1 ? "0${picked.hour}" : picked.hour}:${picked.minute.toString().length == 1 ? "0${picked.minute}" : picked.minute}";
        // endDateController.text = DateFormat('yyyy-MM-dd').format(picked);
        FocusManager.instance.primaryFocus?.unfocus();
      });
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
