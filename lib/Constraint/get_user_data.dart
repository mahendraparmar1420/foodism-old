import 'package:foodism/Constraint/shared_preferences_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';

import '../main.dart';

getUserToken() {
  String token =
      SharedPref.localStorage.getString(SharedPrefConstraint.token) == null
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.token)
              .toString();
  return token;
}

getUserId() {
  String userId =
      SharedPref.localStorage.getString(SharedPrefConstraint.userID) == null
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.userID)
              .toString();

  return userId;
}

getUserEmail() {
  String email =
      SharedPref.localStorage.getString(SharedPrefConstraint.emailId) == null
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.emailId)
              .toString();
  return email;
}

getUserNumber() {
  String number =
      SharedPref.localStorage.getString(SharedPrefConstraint.mobileNumber) ==
              null
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.mobileNumber)
              .toString();
  return number;
}

getUserCountryCode() {
  String country_code =
      SharedPref.localStorage.getString(SharedPrefConstraint.countryCode) ==
              null
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.countryCode)
              .toString();
  return country_code;
}

getUserName() {
  String name =
      SharedPref.localStorage.getString(SharedPrefConstraint.userName) == "null"
          ? "User"
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.userName)
              .toString();
  return name;
}

getUserName2() {
  String name =
      SharedPref.localStorage.getString(SharedPrefConstraint.userName) == "null"
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.userName)
              .toString();
  return name;
}

getUserHandler() {
  String name =
      SharedPref.localStorage.getString(SharedPrefConstraint.userHandler) ==
              null
          ? ""
          : SharedPref.localStorage
              .getString(SharedPrefConstraint.userName)
              .toString();
  return name;
}

getUserImage() {
  String image = SharedPref.localStorage
              .getString(SharedPrefConstraint.userImage) ==
          null
      ? ""
      : "${StringConstraint.s3ProfileURL}/${SharedPref.localStorage.getString(SharedPrefConstraint.userImage).toString()}";
  return image;
}

getEmailBool() {
  bool? name =
      SharedPref.localStorage.getBool(SharedPrefConstraint.viewEmail) == null
          ? false
          : SharedPref.localStorage.getBool(SharedPrefConstraint.viewEmail);
  return name;
}

getMobileBool() {
  bool? name =
      SharedPref.localStorage.getBool(SharedPrefConstraint.viewMobile) == null
          ? false
          : SharedPref.localStorage.getBool(SharedPrefConstraint.viewMobile);
  return name;
}

getReferCode() {
  String? name = SharedPref.localStorage
              .getString(SharedPrefConstraint.referralCode) ==
          null
      ? ""
      : SharedPref.localStorage.getString(SharedPrefConstraint.referralCode);
  return name;
}

getGoogleLogin() {
  bool? google = SharedPref.localStorage
              .getBool(SharedPrefConstraint.loginWithGoogle) ==
          null
      ? false
      : SharedPref.localStorage.getBool(SharedPrefConstraint.loginWithGoogle);
  return google;
}

getCustomerBalance() {
  int? userBalance =
      SharedPref.localStorage.getInt(SharedPrefConstraint.userBalance) == null
          ? 0
          : SharedPref.localStorage.getInt(SharedPrefConstraint.userBalance);
  return userBalance;
}

getFacebookLogin() {
  bool? google = SharedPref.localStorage
              .getBool(SharedPrefConstraint.loginWithFacebook) ==
          null
      ? false
      : SharedPref.localStorage.getBool(SharedPrefConstraint.loginWithFacebook);
  return google;
}

///Api Date Set into Controller
gettingDateSet(String? date) {
  var year, day, month;
  if (date != null) {
    year = date.split('-').first;
    day = date.split('-').last;
    month = date.substring(5, 7);

    print("Month ==> $month Year $year Day $day");
  }
  return date == null ? "" : "$day-$month-$year";
}

///Controller Date Pass into API
satedDate(String? date) {
  var year, day, month;
  if (date != null && date != "") {
    day = date.split('-').first;
    year = date.split('-').last;
    month = date.substring(3, 5);

    print("Month ==> $month Year $year Day $day");
  }
  return date == null ? "" : "$year-$month-$day";
}
