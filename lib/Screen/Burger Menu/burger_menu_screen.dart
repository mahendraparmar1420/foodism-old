import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Burger%20Menu/Utils/text_field_question_widget.dart';
import 'package:foodism/Screen/Burger%20Menu/Model/bloc/feed_back_bloc.dart';
import 'package:foodism/Screen/Burger%20Menu/Model/entity/feed_back_request.dart';
import 'package:foodism/Screen/Burger%20Menu/Model/state/feed_back_state.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/tab_controller.dart';
import '../../main.dart';
import 'Utils/text_field_widget.dart';

int? que5Check;

class BurgerMenu extends StatefulWidget {
  const BurgerMenu({Key? key}) : super(key: key);

  @override
  State<BurgerMenu> createState() => _BurgerMenuState();
}

class _BurgerMenuState extends State<BurgerMenu> {
  List<String> que1List = [
    "Home Chef",
    "Home Baker",
    "Foodpreneur/Restaurareur",
    "Food Blogger",
    "Professional Chef",
    "Vendor",
    "Consultant",
    "Food Photographer/Videographer",
    "Health and Wellness Service Provider",
    "Any other"
  ];

  List<String> que1ListString = [];

  List<String> que2List = [
    "Less than 2 years",
    "Between 2 to 5 years",
    "Between 5 to 10 years",
    "Between 10 to 15 years",
    "More than 15 years",
  ];

  List<String> que2ListString = [];

  List<String> que3List = [
    "Yes - Professionally",
    "Yes - Personally",
    "Maybe",
    "Any Other",
    "No (Please Go To Q-6)",
  ];

  List<String> que3ListString = [];

  List<String> socialMedia = [
    "Facebook",
    "Twitter",
    "Instagram",
    "Linkedin",
    "Other",
  ];

  List<String> socialMediaList = [];
  List<TextEditingController> socialTextEdit = <TextEditingController>[];
  String? que5;
  bool success = false;
  FeedBackBloc feedBackBloc = FeedBackBloc();
  FeedBackRequest feedBackRequest = FeedBackRequest();
   bool? isValid;
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController nameOfCongController = TextEditingController();
  TextEditingController socialMediaController = TextEditingController();
  TextEditingController birthDate = TextEditingController();
  TextEditingController que4Controller = TextEditingController();
  TextEditingController que6Controller = TextEditingController();

  FocusNode myFocusNodeName = FocusNode();
  FocusNode myFocusNodeMobile = FocusNode();
  FocusNode myFocusNodeEmail = FocusNode();
  FocusNode myFocusNodeLocation = FocusNode();
  FocusNode myFocusNodeNameOfOrg = FocusNode();
  FocusNode myFocusNodeBirthDay = FocusNode();
  FocusNode myFocusNodeSocial = FocusNode();
  FocusNode myFocusNodeQue4 = FocusNode();
  FocusNode myFocusNodeQue6 = FocusNode();

  /// listen Feed Back
  listenFeedBack() {
    feedBackBloc.feedBackState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          success = true;
          print("pass$success");
          // AppUtils.instance
          //     .pushScreen(context, MainHomeScreen(), isRemoveUntil: true);
          // }
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors == APIMessageStringConstants.unAuthorized) {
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
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    que5Check = 0;
    listenFeedBack();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: () async {
        //  nameController.text = "";
        //  emailController.text = "";
        //  mobileNumberController.text = "";
        //  locationController.text = "";
        //  nameOfCongController.text = "";
        //  socialMediaController.text = "";
        //  birthDate.text = "";
        //  socialMediaList.clear();
        //  que1List.clear();
        //  que1ListString.clear();
        //  que2ListString.clear();
        //  que3ListString.clear();
        //  que2List.clear();
        //  que3List.clear();
        //  que4Controller.text = "";
        //  que6Controller.text = "";
        // AppUtils.instance.popScreen(context);
        return true;
      },
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: LayoutBuilder(builder: (context, constraint) {
          return Scaffold(
            appBar: buildAppBar(
                name: StringConstraint.registrationForm,
                context: context,
                size: size,
                backGroundColor: AppColors.scaffoldBackGroundColor,
                textColor: AppColors.appBarBlackText),
            backgroundColor: AppColors.scaffoldBackGroundColor,
            body: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(size.width * 0.05),
                      topLeft: Radius.circular(size.width * 0.05))),
              child: SingleChildScrollView(child: _feedBackMain(size)),
            ),
            bottomNavigationBar: success == true
                ? Container(
                    color: Colors.transparent,
                    height: 10,
                  )
                : Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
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
                                  border:
                                      Border.all(color: AppColors.appRedColor),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
                              height: size.height * 0.06,
                              width: size.width * 0.43,
                              child: Center(
                                child: Text(
                                  StringConstraint.cancel,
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
                              if (validationMessages(true) == true) {
                                apiCalling();
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: validationMessages(false) == true
                                      ? AppColors.primaryColor
                                      : AppColors.lightGrey,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
                              height: size.height * 0.06,
                              width: size.width * 0.43,
                              child: Center(
                                child: Text(
                                  StringConstraint.save,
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
          );
        }),
      ),
    );
  }

  /// Main Widget
  mainWidget(Size size, BuildContext context) {
    TextStyle textStyle = TextStyle(
        color: AppColors.textFontColor1,
        fontSize: size.width * 0.05,
        fontFamily: AppFont.latoRegular);

    return success == true
        ? SizedBox(
            height: size.height,
            width: size.width,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
              child: Column(children: [
                SizedBox(
                  height: size.height * 0.05,
                ),
                Text(StringConstraint.feedBackSuccessText, style: textStyle),
                Text(
                  StringConstraint.feedBackSuccessText2,
                  style: textStyle,
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                Text(
                  StringConstraint.feedBackSuccessText3,
                  style: textStyle,
                ),
              ]),
            ),
          )
        : Column(
            children: [
              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.07,
                        vertical: size.width * 0.03),
                    child: Text(
                      StringConstraint.feedBackText1,
                      style: TextStyle(
                          fontFamily: AppFont.latoRegular,
                          fontSize: size.width * 0.04),
                    ),
                  ),
                  QueListTextField(
                    textCapitalization: TextCapitalization.none,
                    myFocusNode: myFocusNodeName,
                    labelText: StringConstraint.name,
                    controller: nameController,
                    read: false,
                    iconCheck: true,
                    textInputType: TextInputType.name,
                    onChanged: (value) {
                      nameController =
                          TextEditingController(text: value.trim());
                    },
                    onTap: () {
                      if (myFocusNodeName.hasFocus == false) {
                        SystemChannels.textInput
                            .invokeListMethod("TextInput.hide");
                        FocusScope.of(context).requestFocus(myFocusNodeName);
                      } else {
                        FocusScope.of(context).requestFocus(myFocusNodeName);
                      }
                    },
                    inputFormatters: [
                      NoLeadingSpaceFormatter(),
                      FilteringTextInputFormatter.deny(REGEX_EMOJI),
                      FilteringTextInputFormatter.allow(RegExp(r"[a-z A-Z]")),
                    ],
                  ),
                  QueListTextField(
                    textCapitalization: TextCapitalization.none,
                    myFocusNode: myFocusNodeMobile,
                    labelText: StringConstraint.mobileNumber,
                    controller: mobileNumberController,
                    read: false,
                    iconCheck: true,
                    textInputType: TextInputType.number,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(10),
                      NoLeadingSpaceFormatter(),
                      FilteringTextInputFormatter.deny(REGEX_EMOJI),
                      FilteringTextInputFormatter.allow(RegExp(r"[0-9]") ),
                    ],
                    onChanged: (value) {
                      mobileNumberController =
                          TextEditingController(text: value.trim());
                    },
                    onTap: () {
                      if (myFocusNodeMobile.hasFocus == false) {
                        SystemChannels.textInput
                            .invokeListMethod("TextInput.hide");
                        FocusScope.of(context).requestFocus(myFocusNodeMobile);
                      } else {
                        FocusScope.of(context).requestFocus(myFocusNodeMobile);
                      }
                    },
                  ),
                  QueListTextField(
                    textCapitalization: TextCapitalization.none,
                    myFocusNode: myFocusNodeEmail,
                    labelText: StringConstraint.emailAddress,
                    controller: emailController,
                    textInputType: TextInputType.emailAddress,
                    read: false,
                    iconCheck: true,
                    inputFormatters: [                     NoLeadingSpaceFormatter(),FilteringTextInputFormatter.deny(REGEX_EMOJI),
                    ],

                    onChanged: (value) {
                      emailController =
                          TextEditingController(text: value.trim());
                      isValid = EmailValidator.validate(emailController.text);
                      isValid = EmailValidator.validate(value);

                    },
                    onTap: () {
                      if (myFocusNodeEmail.hasFocus == false) {
                        SystemChannels.textInput
                            .invokeListMethod("TextInput.hide");
                        FocusScope.of(context).requestFocus(myFocusNodeEmail);
                      } else {
                        FocusScope.of(context).requestFocus(myFocusNodeEmail);
                      }
                    },
                  ),
                  QueListTextField(
                    textCapitalization: TextCapitalization.none,
                    myFocusNode: myFocusNodeLocation,
                    labelText: StringConstraint.location,
                    controller: locationController,
                    icon: Icons.location_on,
                    read: false,
                    iconCheck: false,
                    textInputType: TextInputType.name,
                    inputFormatters: [                      NoLeadingSpaceFormatter(),FilteringTextInputFormatter.deny(REGEX_EMOJI),
                    ],
                    onChanged: (value) {
                      locationController =
                          TextEditingController(text: value.trim());
                    },
                    onTap: () {
                      if (myFocusNodeLocation.hasFocus == false) {
                        SystemChannels.textInput
                            .invokeListMethod("TextInput.hide");
                        FocusScope.of(context)
                            .requestFocus(myFocusNodeLocation);
                      } else {
                        FocusScope.of(context)
                            .requestFocus(myFocusNodeLocation);
                      }
                    },
                  ),
                  QueListTextField(
                    textCapitalization: TextCapitalization.none,
                    myFocusNode: myFocusNodeNameOfOrg,
                    labelText: StringConstraint.nameOfOrg,
                    controller: nameOfCongController,
                    read: false,
                    iconCheck: false,
                    textInputType: TextInputType.name,
                    inputFormatters: [                      NoLeadingSpaceFormatter(),FilteringTextInputFormatter.deny(REGEX_EMOJI),
                    ],
                    onChanged: (value) {
                      nameOfCongController =
                          TextEditingController(text: value.trim());
                    },
                    onTap: () {
                      if (myFocusNodeNameOfOrg.hasFocus == false) {
                        SystemChannels.textInput
                            .invokeListMethod("TextInput.hide");
                        FocusScope.of(context)
                            .requestFocus(myFocusNodeNameOfOrg);
                      } else {
                        FocusScope.of(context)
                            .requestFocus(myFocusNodeNameOfOrg);
                      }
                    },
                  ),
                  QueListTextField(
                      textCapitalization: TextCapitalization.none,
                      onTap: () {
                        _selectDate(context);
                      },
                      myFocusNode: myFocusNodeBirthDay,
                      labelText: StringConstraint.birthDate,
                      controller: birthDate,
                      read: true,
                      iconCheck: false,
                      textInputType: TextInputType.name,
                      icon: Icons.calendar_month,inputFormatters: [                      NoLeadingSpaceFormatter(),FilteringTextInputFormatter.deny(REGEX_EMOJI),
                  ]),
                  QueListTextField(
                    textCapitalization: TextCapitalization.none,
                    myFocusNode: myFocusNodeSocial,
                    labelText: StringConstraint.socialMediaPresence,
                    controller: socialMediaController,
                    read: true,
                    iconCheck: false,
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    textInputType: TextInputType.text,
                    inputFormatters: [                      NoLeadingSpaceFormatter(),FilteringTextInputFormatter.deny(REGEX_EMOJI),
                    ],
                  ),

                  ///
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.025,
                        vertical: size.width * 0.0),
                    child: Wrap(
                        children: socialMedia
                            .map(
                              (interest) => Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.01,
                                    vertical: size.height * 0.005),
                                child: Visibility(
                                  //   visible: ,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: socialMediaList.contains(interest)
                                          ? AppColors.textFontColor2
                                          : Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black54,
                                          blurRadius: 1.5,
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: size.width * 0.02,
                                          vertical: size.height * 0.005),
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {});
                                          if (!socialMediaList
                                              .contains(interest)) {
                                            socialMediaList.add(interest);
                                          } else {
                                            if (socialMediaList
                                                .contains(interest)) {
                                              socialMediaList.removeWhere(
                                                  (val) => val == interest);
                                            }
                                          }
                                          var a = socialMediaList
                                              .toString()
                                              .split("]")
                                              .first;
                                          var b = a.toString().split("[").last;
                                          socialMediaController =
                                              TextEditingController(
                                                  text: b.toString());
                                        },
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              interest.toString(),
                                              style: TextStyle(
                                                  fontSize: size.width * 0.03,
                                                  color: socialMediaList
                                                          .contains(interest)
                                                      ? Colors.white
                                                      : Colors.black,
                                                  fontFamily:
                                                      AppFont.latoRegular),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList()),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.04, vertical: size.width * 0.01),
                child: Divider(color: AppColors.fontColor),
              ),
              QueList(
                  que1: "1.",
                  que2: StringConstraint.que1,
                  que3: StringConstraint.queSmall1,
                  que3Check: true,
                  size: size,
                  list: que1List,
                  selectedList: que1ListString),
              QueList(
                  que1: "2.",
                  que2: StringConstraint.que2,
                  que3: "",
                  que3Check: false,
                  size: size,
                  list: que2List,
                  selectedList: que2ListString),
              QueList(
                  singleCheckBox: true,
                  que1: "3.",
                  que2: StringConstraint.que3,
                  que3: StringConstraint.queSmall3,
                  que3Check: true,
                  size: size,
                  list: que3List,
                  selectedList: que3ListString),
              TextFieldQue(
                  que1: "4.",
                  que2: StringConstraint.que4,
                  controller: que4Controller,
                  myFocusNode: myFocusNodeQue4),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.07, vertical: size.width * 0.03),
                child: Column(
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                              text: "5.",
                              style: B2BConstraint.b2BQueTextStyle(size)),
                          WidgetSpan(
                              child: SizedBox(
                            width: size.width * 0.01, // your of space
                          )),
                          TextSpan(
                              text: StringConstraint.que5.toString(),
                              style: B2BConstraint.b2BQueTextStyle(size)),
                        ],
                      ),
                    ),
                    Row(children: [
                      Row(
                        children: [
                          Radio(
                            value: 0,
                            groupValue: que5Check,
                            onChanged: (value) {
                              print(value);
                              setState(() {
                                que5Check = value as int;
                                que5 = "Yes";
                              });
                            },
                            autofocus: true,
                            activeColor: AppColors.appRedColor,
                          ),
                          Text("Yes",
                              style: TextStyle(
                                fontSize: size.width * 0.04,
                                fontFamily: AppFont.latoRegular,
                                fontWeight: FontWeight.w500,
                              )),
                        ],
                      ),
                      SizedBox(
                        width: size.width * 0.07,
                      ),
                      Row(
                        children: [
                          Radio(
                            value: 1,
                            groupValue: que5Check,
                            onChanged: (value) {
                              print(value);
                              setState(() {
                                que5Check = value as int;
                                que5 = "No";
                              });
                            },
                            autofocus: true,
                            activeColor: AppColors.appRedColor,
                          ),
                          Text("No",
                              style: TextStyle(
                                fontSize: size.width * 0.04,
                                fontFamily: AppFont.latoRegular,
                                fontWeight: FontWeight.w500,
                              )),
                        ],
                      ),
                    ]),
                  ],
                ),
              ),
              TextFieldQue(
                  que1: "6.",
                  que2: StringConstraint.que6,
                  controller: que6Controller,
                  myFocusNode: myFocusNodeQue6),
            ],
          );
  }

  Widget QueList(
      {list, size, selectedList, que1, que2, que3, singleCheckBox, que3Check}) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.07, vertical: size.width * 0.03),
      child: Container(
          child: Column(
        children: [
          Container(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                      text: que1.toString(),
                      style: B2BConstraint.b2BQueTextStyle(size)),
                  WidgetSpan(
                      child: SizedBox(
                    width: size.width * 0.01, // your of space
                  )),
                  TextSpan(
                      text: que2.toString(),
                      style: B2BConstraint.b2BQueTextStyle(size)),
                  TextSpan(
                      text: que3.toString(),
                      style: B2BConstraint.b2BQueSmallTextStyle(size)),
                ],
              ),
            ),
          ),

          ListView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: list.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  height: size.height * 0.045,
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Checkbox(
                        activeColor: AppColors.appRedColor,
                        value: selectedList.contains(list[index]) == true
                            ? true
                            : false,
                        onChanged: (bool? val) {
                          print(val);
                          setState(() {
                            if (val == true) {
                              print(list[index]);
                              print("X1");
                              if (singleCheckBox == true) {
                                selectedList.clear();
                              }
                              selectedList.add(list[index]);
                            }
                            if (val == false) {
                              print("X2");
                              selectedList.remove(list[index]);
                            }
                            // widget.selectedList[index];
                          });
                        },
                      ), //Ch
                      InkWell(
                        onTap: () {
                          setState(() {
                            if ((selectedList.contains(list[index]) == true
                                    ? true
                                    : false) ==
                                false) {
                              selectedList.add(list[index]);
                            } else {
                              selectedList.remove(list[index]);
                            }
                          });
                        },
                        child: Text(list[index].toString(),
                            style: TextStyle(
                              fontSize: size.width * 0.04,
                              fontFamily: AppFont.latoRegular,
                              fontWeight: FontWeight.w500,
                            )),
                      ),
                    ],
                  ),
                );
              }),
          // ListView.builder(
          //     shrinkWrap: true,
          //     physics: BouncingScrollPhysics(),
          //     itemCount: widget.list.length,
          //     itemBuilder: (context, index) {
          //       return Row(
          //         // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Checkbox(
          //             activeColor: AppColors.appRedColor,
          //             value: widget.selectedList.contains(widget.list[index]) ==
          //                     true
          //                 ? true
          //                 : false,
          //             onChanged: (bool? val) {
          //               print(val);
          //               setState(() {
          //                 if (val == true) {
          //                   widget.selectedList.add(widget.selectedList[index]);
          //                 }
          //                 if (val == false) {
          //                   widget.selectedList
          //                       .remove(widget.selectedList[index]);
          //                 }
          //                 // widget.selectedList[index];
          //               });
          //             },
          //           ), //Ch
          //           Text(widget.list[index].toString(),
          //               style: TextStyle(
          //                 fontSize: widget.size.width * 0.04,
          //                 fontFamily: AppFont.latoRegular,
          //                 fontWeight: FontWeight.w500,
          //               )),
          //         ],
          //       );
          //     }),
        ],
      )),
    );
  }

  /// Stream Feed Back
  Widget _feedBackMain(Size size) => StreamBuilder<FeedBackState>(
      stream: feedBackBloc.feedBackState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return SizedBox(
              width: size.width, child: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(size, context);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(size, context);
        }
        return mainWidget(size, context);
      });

  /// select Date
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
                foregroundColor: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        birthDate.text = DateFormat('dd-MM-yyyy').format(picked);
        FocusManager.instance.primaryFocus?.unfocus();
      });
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  /// validation
  validationMessages(bool value) {
    /// Name
    if (nameController.text.isEmpty) {
      value == true ? StringConstraint.enterName.showToast(context) : "";
      return false;
    }

    /// Mobile Number
    else if (mobileNumberController.text.isEmpty ||
        mobileNumberController.text.length != 10) {
      value == true
          ? StringConstraint.enterMobileNumber.showToast(context)
          : "";
      return false;
    }

    /// Email
    else if (emailController.text.isEmpty || isValid == false) {
      value == true
          ? StringConstraint.enterEmailAddress.showToast(context)
          : "";
      return false;
    }

    /// social Media Presence
    else if (socialMediaController.text.isEmpty) {
      value == true
          ? StringConstraint.socialMediaPresenceValidation.showToast(context)
          : "";
      return false;
    }

    /// que 1
    else if (que1ListString.isEmpty) {
      value == true ? StringConstraint.que1Validation.showToast(context) : "";
      return false;
    }

    /// que 2
    else if (que2ListString.isEmpty) {
      value == true ? StringConstraint.que2Validation.showToast(context) : "";
      return false;
    }

    /// que 3
    else if (que3ListString.isEmpty) {
      value == true ? StringConstraint.que3Validation.showToast(context) : "";
      return false;
    } else {
      return true;
    }
  }

  /// API Calling
  apiCalling() async {
    var que1 = que1ListString.toString().split("]").first;
    var que1List = que1.toString().split("[").last;

    var que2 = que2ListString.toString().split("]").first;
    var que2List = que2.toString().split("[").last;

    var que3 = que3ListString.toString().split("]").first;
    var que3List = que3.toString().split("[").last;

    var date = satedDate(birthDate.text);

    feedBackRequest.name = nameOfCongController.text;
    feedBackRequest.email = emailController.text;
    feedBackRequest.mobileNumber = mobileNumberController.text;
    feedBackRequest.location = locationController.text;
    feedBackRequest.organization = nameOfCongController.text;
    feedBackRequest.applicable = que1List;
    feedBackRequest.foodIndustry = que2List;
    feedBackRequest.collaborateWithUs = que3List;
    feedBackRequest.collaborateWithYou = que4Controller.text;
    feedBackRequest.fUpdates = que5;
    feedBackRequest.anythings = que6Controller.text;
    feedBackRequest.dob = date;
    feedBackRequest.fbMedia =
        socialMediaList.contains("Facebook") ? "Facebook" : "";
    feedBackRequest.trMedia =
        socialMediaList.contains("Twitter") ? "Twitter" : "";
    feedBackRequest.igMedia =
        socialMediaList.contains("Instagram") ? "Instagram" : "";
    feedBackRequest.lnMedia =
        socialMediaList.contains("Linkedin") ? "Linkedin" : "";
    feedBackRequest.other = socialMediaList.contains("Other") ? "Other" : "";
    feedBackBloc.feedBackDs(feedBackRequest: feedBackRequest);
  }
}
