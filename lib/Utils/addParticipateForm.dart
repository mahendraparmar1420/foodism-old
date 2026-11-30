/// File Name : confirmationForParticipate.dart
/// Created by: Devrashi Dhamecha
/// Created Date : 16-SEPT-2022
/// Purpose : for Confirmation Participate


import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Screen/Main%20Display/main_home.dart';
import 'package:foodism/Utils/bottomsheet_header.dart';
import 'package:foodism/Utils/default_popup.dart';
import 'package:foodism/Utils/showImageLoaded.dart';
import 'package:foodism/Utils/tab_controller.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import '../Constraint/api_message_string_constants.dart';
import '../Constraint/font_constraint.dart';
import '../Constraint/get_user_data.dart';
import '../Constraint/shared_preferences_constraint.dart';
import '../Constraint/string_constraint.dart';
import '../Screen/Home_screen/Events/model/bloc/add_participant_bloc.dart';
import '../Screen/Home_screen/Events/model/entity/add_participant_request.dart';
import '../Screen/Home_screen/Events/model/entity/add_participant_response.dart';
import '../internet_checker.dart';
import '../main.dart';
import 'app_utils.dart';
import 'buildRedButton.dart';
import 'noLeadingSpaceFormatter.dart';


AddParticipantBloc addParticipantBloc = AddParticipantBloc();
AddParticipantRequest addParticipantRequest = AddParticipantRequest();
addParticipantData participantData = addParticipantData();

TextEditingController fullNameController = TextEditingController();
TextEditingController emailAddress = TextEditingController();
TextEditingController mobileController = TextEditingController();
int? radioSelected = 1;
String? radioButtonValue;
bool? isValid;



/// Listen Add Participant
listenAddParticipant(BuildContext context) {
  addParticipantBloc.addParticipant.listen((value) async {
    if (value.isCompleted()) {
      if (value.data!.success == true) {
        // participantData = value.data!.data!;
        // Navigator.pop(context);
        Provider.of<RecipeController>(context,listen: false).changeRecipeTab(1);
    defaultPopup(context, StringConstraint.registrationSuccessfully);
        // var a = await
        // eventIsNowUnderReviewBs(context);
        // if (a == true) {
        //   Provider.of<RecipeController>(context,listen: false).changeRecipeTab(1);
        //   AppUtils.instance.pushScreen(context, MainHomeScreen(),isRemoveUntil: true);
        // }
        // if (mounted) {
        //   setState(() {});
        // }
      } else {
        print("XXXX");
        if (value.data!.errors![0].message == APIMessageStringConstants.unAuthorized) {
          // print("if");
           StringConstraint.unAuthorisedText.showToast(context);
          // Provider.of<HomeTabController>(context, listen: false)
          //     .changeProductTab(Tabs.home, 0);
          // AppUtils.instance.popScreen(context);
          // SharedPref.localStorage.remove(SharedPrefConstraint.token);
        } else {
          print("else");
          // setState(() {
          //   value.data.!.showToast(context);
          // });
        }
      }
    }
    if (value.isError()) {
      print(value.error);
      print("error");
      StringConstraint.somethingWrong.showToast(context);
    }
  });
}

addParticipateForm(BuildContext context,int? eventId) {
  fullNameController = TextEditingController(text: getUserName()=="null" ? "" : getUserName());
  emailAddress = TextEditingController(text: getUserEmail()=="null" ? "" : getUserEmail());
  mobileController = TextEditingController(text: getUserNumber()=="null" ?  "":getUserNumber());
  return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        listenAddParticipant(context);
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Container(
          height: size.height * 0.9,
          color: AppColors.lightGrey,
          child: Column(
            children: [
              BottomSheetHeader(
                  size: size,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  text: "Registration Process"),
              Expanded(
                child: Container(
                  decoration: ComponentConstraint.whiteDecoration,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        /// Full Name
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01),
                          child: TextField(
                            cursorColor: Colors.black,
                            style: TextStyle(
                                fontFamily: AppFont.textFieldFontStyle),
                            controller: fullNameController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              // border: InputBorder.none,
                              hintText: "Enter your full name",
                              labelText: "Full Name",
                              labelStyle: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                              hintStyle: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                              filled: true,
                            ),
                          ),
                        ),

                        /// Email Address
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01),
                          child: TextField(
                            cursorColor: Colors.black,
                            style: TextStyle(
                                fontFamily: AppFont.textFieldFontStyle),
                            controller: emailAddress,
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (value){
                              emailAddress =
                                  TextEditingController(text: value.trim());
                              isValid = EmailValidator.validate(emailAddress.text);
                              isValid = EmailValidator.validate(value);
                            },
                            inputFormatters: [
                            FilteringTextInputFormatter.deny(REGEX_EMOJI),
                            NoLeadingSpaceFormatter()
                            ],
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter your email address",
                              labelText: "Email Address",
                              labelStyle: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),

                              hintStyle: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                              filled: true,
                            ),
                          ),
                        ),

                        /// Mobile Number
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01),
                          child: TextField(
                            cursorColor: Colors.black,
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                                fontFamily: AppFont.textFieldFontStyle),
                            controller: mobileController,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                              FilteringTextInputFormatter.deny(REGEX_EMOJI),
                              NoLeadingSpaceFormatter()
                            ],
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter your mobile number",
                              labelText: "Mobile Number",
                              labelStyle: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                              hintStyle: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                              filled: true,
                            ),
                          ),
                        ),
                        Text("Communication Preference",style: TextStyle(fontSize: size.width * 0.04,fontFamily: AppFont.latoRegular),),
                        Row(
                          children: [
                            Container(
                              width: size.width * 0.05,
                              child: Radio(
                                value: 1,
                                groupValue: radioSelected,
                                autofocus: true,
                                onChanged: (value) {
                                  setState(() {
                                    radioSelected = value as int;
                                    print(value);
                                  });
                                },
                                  activeColor: AppColors.primaryColor
                              ),
                            ),
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal: size.width * 0.02),
                              child: Text(
                                "Phone",
                                style: TextStyle( fontSize: size.width * 0.04,fontFamily: AppFont.latoRegular),
                              ),
                            ),
                            Container(
                              width: size.width * 0.05,
                              child: Radio(
                                value: 2,
                                groupValue: radioSelected,
                                onChanged: (value) {
                                  setState(() {
                                    radioSelected = value as int;
                                  });
                                },
                                  activeColor: AppColors.primaryColor
                              ),
                            ),
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal: size.width * 0.02),
                              child: Text(
                                "Email",
                                style: TextStyle(fontSize: size.width * 0.04, fontFamily: AppFont.latoRegular),
                              ),
                            ),
                            Container(
                              width: size.width * 0.05,
                              child: Radio(
                                value: 3,
                                groupValue: radioSelected,
                                onChanged: (value) {
                                  setState(() {
                                    radioSelected = value as int;
                                  });
                                },
                                activeColor: AppColors.primaryColor,
                              ),
                            ),
                            Padding(
                              padding:  EdgeInsets.only(left: size.width * 0.02),
                              child: Text(
                                "Any",
                                style: TextStyle( fontSize: size.width * 0.04, fontFamily: AppFont.latoRegular),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ),
              ),
              buildButton(
                size: size,
                fontSize: 0.05,
                heightSize: 0.06,
                widthSize: 0.9,
                text: StringConstraint.register,
                onTap: () {
                  // defaultPopup(context, StringConstraint.registrationSuccessfully);
                  allTextFieldEmpty(context,eventId);
                },
              ),            ],
          ),
        );
      });
      });


}

allTextFieldEmpty(context,int? eventId) {

  if (fullNameController.text.isEmpty) {
    StringConstraint.enterFullName.showToast(context);
    return false;
  }
  else if (emailAddress.text.isEmpty || isValid == false) {
    StringConstraint.enterEmailAddress.showToast(context);
    return false;
  }
  else if (mobileController.text.isEmpty) {
    StringConstraint.enterMobileNumber.showToast(context);
    return false;
  }

  else {
    validationAndAddParticipantApiCall(eventId,context);
  }
  return true;
}


/// Add Participant API Call
validationAndAddParticipantApiCall(int? eventId,context) async {
  addParticipantRequest.email = emailAddress.text;
  addParticipantRequest.phone = mobileController.text;
  addParticipantRequest.fullName = fullNameController.text;
  addParticipantRequest.communicationPreference = radioSelected == 1? "phone" : radioSelected == 2 ? "email"  : "any";
  addParticipantRequest.eventId = eventId.toString();


  print("add Request is ===================>>>>>>>>>>>${addParticipantRequest.toJson()}");
   if (await statusChecker() == InternetConnectionStatus.connected) {
     addParticipantBloc.addParticipantDs(participantRequest:  addParticipantRequest);
   } else {
     noInternetNavigator(context);
   }
}

