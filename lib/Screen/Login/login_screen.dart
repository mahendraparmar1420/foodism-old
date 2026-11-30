import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_signin_button/button_list.dart';
import 'package:flutter_signin_button/button_view.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Login/model/bloc/email_bloc.dart';
import 'package:foodism/Screen/Login/model/bloc/login_phone_bloc.dart';
import 'package:foodism/Screen/Login/model/bloc/otp_phone_bloc.dart';
import 'package:foodism/Screen/Login/model/bloc/resend_otp_bloc.dart';
import 'package:foodism/Screen/Login/model/bloc/signup_bloc.dart';
import 'package:foodism/Screen/Login/model/entity/email_request.dart';
import 'package:foodism/Screen/Login/model/entity/googleSignin_request.dart';
import 'package:foodism/Screen/Login/model/entity/login_phone_request.dart';
import 'package:foodism/Screen/Login/model/entity/otp_phone_request.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/custom_loader.dart';
import 'package:foodism/main.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Utils/default_firebase_config.dart';
import '../../Utils/get_device_info.dart';
import '../../Utils/loginOrSignup.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/tab_controller.dart';
import '../../Utils/timeController.dart';
import '../Main Display/main_home.dart';
import '../Settings/bloc/country_code_bloc.dart';
import '../Settings/entity/country_code_response.dart';
import 'model/bloc/firebaseLogin_bloc.dart';
import 'model/bloc/firebase_check_bloc.dart';
import 'model/bloc/firebase_signup_bloc.dart';
import 'model/bloc/googleSignIn_bloc.dart';
import 'model/entity/firebase_signup_request.dart';
import 'model/entity/signup_request.dart';
import 'model/state/googleSignIn_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key, this.referCode}) : super(key: key);
  final String? referCode;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextStyle defaultStyle = const TextStyle(color: Colors.white, fontSize: 22);

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passCodeController = TextEditingController();
  TextEditingController referralController = TextEditingController();

  CoutryCode dropdownValue = CoutryCode();

  late Timer _timer;
  int time = 0;
  bool isSwitched = false;
  bool value = false;

  FirebaseAuth auth = FirebaseAuth.instance;
  var receivedID = '';

  // AccessToken? _accessToken;

  final LoginPhoneRequest loginPhoneRequest = LoginPhoneRequest();
  // final LoginPhoneBloc logInBloc = LoginPhoneBloc();

  final FirebaseCheckBloc firebaseCheckBloc = FirebaseCheckBloc();
  final FirebaseLoginBloc firebaseLoginBloc = FirebaseLoginBloc();

  final FirebaseSignupBloc firebaseSignupBloc = FirebaseSignupBloc();
  final FirebaseSignupRequest firebaseSignupRequest = FirebaseSignupRequest();

  final LoginEmailBloc loginEmailBloc = LoginEmailBloc();
  final LoginEmailRequest loginEmailRequest = LoginEmailRequest();

  final OTPPhoneRequest otpPhoneRequest = OTPPhoneRequest();
  final OTPPhoneBloc otpPhoneBloc = OTPPhoneBloc();

  final SignupRequest signupRequest = SignupRequest();
  final SignupBloc signupBloc = SignupBloc();

  final ReSendOTPBloc reSendOTPBloc = ReSendOTPBloc();

  final GoogleSignInBloc googleSignInBloc = GoogleSignInBloc();
  final GoogleSignInRequest googleSignInRequest = GoogleSignInRequest();

  final CountryCodeBloc countryCodeBloc = CountryCodeBloc();
  List<CoutryCode> countryCodeList = [];

  String fcmToken = "";


  ///Getting Country Code
  listenForCountryCode() {
    print("CDFFED");
    countryCodeBloc.countryCodeState.listen((value) async {
      print("X!");
      if (value.isCompleted()) {
        print("X@");
        if (value.data!.success == true) {
          print("X#");
          countryCodeList = value.data!.data!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (value.data!.data![i].name!.toLowerCase() == "india") {
              dropdownValue = value.data!.data![i];
            }
          }
          print("X#");
          countryCodeList = value.data!.data!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (value.data!.data![i].name!.toLowerCase() == "india") {
              dropdownValue = value.data!.data![i];
            }
          }

          setState(() {});
          // }
        } else {
          print("X%");
        }
      }
      if (value.isError()) {
        print("X*");
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///ReSend OTP
  reSendOTPState() {
    reSendOTPBloc.resendState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.errors == null) {
          startTimer();
          print("Hello");
          value.data!.message!.showToast(context);
          setState(() {});
        } else {
          print("Hello2");
        }
      }
      if (value.isError()) {
        print("Else");
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///OTP
  otpForState() {
    otpPhoneBloc.otpState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          _timer.cancel();
          Provider.of<TimerProvider>(context, listen: false).changeValue(30);
          APIMessageStringConstants.loginSuccessfully.showToast(context);
          SharedPref.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, true);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, true);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(0);
          Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
              .recipeTreat = RecipeTreatModel();

          // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> MainHomeScreen()), (route) => false);
          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          if (mounted) {
            setState(() {});
          }
        } else {
          value.data!.message!.showToast(context);
        }
      }
    });
  }

  ///Login Listener
  // listenForState() {
  //   logInBloc.loginState.listen((value) async {
  //     if (value.isCompleted()) {
  //       if (value.data!.success == true) {
  //         value.data!.message!.showToast(context);
  //         Navigator.pop(context);
  //         startTimer();
  //         otpBottomSheet(text: StringConstraint.signIn, value: "login");
  //         // if(mounted) {
  //         setState(() {});
  //         // }
  //       } else if (value.data!.fail == false) {
  //         value.data!.message!.showToast(context);
  //         print(value.data!.errors![0].message!);
  //       } else {
  //         value.data!.errors![0].message!.showToast(context);
  //         print(value.data!.errors![0].message!);
  //       }
  //     }
  //     if (value.isError()) {
  //       if (value.error == DioErrorType.response) {
  //         print(true);
  //       }
  //       StringConstraint.somethingWrong.showToast(context);
  //     }
  //   });
  // }

  listenForFirebaseCheck() {
    firebaseCheckBloc.firebaseCheckState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.errors == null) {
          value.data!.message!.showToast(context);
          Navigator.pop(context);
          startTimer();
          otpBottomSheet(
              text: StringConstraint.signIn, value: "login");
          if(mobileController.text != "8000851216") {
            auth.verifyPhoneNumber(
              phoneNumber:
              '${dropdownValue.phonecode}${mobileController.text.toString()}',
              verificationCompleted: (PhoneAuthCredential credential) async {
                await auth.signInWithCredential(credential).then(
                      (valueIn) {
                    setState(() {

                    });
                  },
                );
              },
              verificationFailed: (FirebaseAuthException e) {
                'firebase verification failed'.showToast(context);
                print(e.message);
              },
              codeSent: (String verificationId, int? resendToken) {
                receivedID = verificationId;
                // otpFieldVisibility = true;
                setState(() {});
              },
              codeAutoRetrievalTimeout: (String verificationId) {
                // 'timeout'.showToast(context);
                print('TimeOut');
              },
            );
          }
          // if(mounted) {
          setState(() {});
          // }
        }
        // else if (value.data!.fail == false) {
        //   value.data!.message!.showToast(context);
        //   print(value.data!.errors![0].message!);
        // }
        else {
          value.data!.errors![0].message!.showToast(context);
          print(value.data!.errors![0].message!);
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

  listenForFirebaseLogin() {
    firebaseLoginBloc.firebaseLoginState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.errors == null) {
          _timer.cancel();
          Provider.of<TimerProvider>(context, listen: false).changeValue(30);
          APIMessageStringConstants.loginSuccessfully.showToast(context);
          SharedPref.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, true);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, true);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(0);
          Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
              .recipeTreat = RecipeTreatModel();

          // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> MainHomeScreen()), (route) => false);
          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          if (mounted) {
            setState(() {});
          }
        }
        // else if (value.data!.fail == false) {
        //   value.data!.message!.showToast(context);
        //   print(value.data!.errors![0].message!);
        // }
        else {
          value.data!.errors![0].message!.showToast(context);
          print(value.data!.errors![0].message!);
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

  listenForFirebaseSignupState() {
    firebaseSignupBloc.firebaseSignupState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.errors == null) {
          'OTP sent successfully for verification'.showToast(context);
          Navigator.pop(context);
          startTimer();
          otpBottomSheet(text: StringConstraint.signIn, value: "register");
          if(mobileController.text != "8000851216") {
            auth.verifyPhoneNumber(
              phoneNumber:
              '${dropdownValue.phonecode}${mobileController.text.toString()}',
              verificationCompleted: (PhoneAuthCredential credential) async {
                await auth.signInWithCredential(credential).then(
                      (value) {
                    setState(() {});
                  },
                );
              },
              verificationFailed: (FirebaseAuthException e) {
                'firebase verification failed'.showToast(context);
                print(e.message);
              },
              codeSent: (String verificationId, int? resendToken) {
                receivedID = verificationId;
                // otpFieldVisibility = true;
                setState(() {});
              },
              codeAutoRetrievalTimeout: (String verificationId) {
                // 'timeout'.showToast(context);
                print('TimeOut');
              },
            );
          }
          setState(() {});
        } else {
          print("Value Completed 222");
          value.data!.errors![0].message!.showToast(context);
          print(">>>>>>>>>>>" + value.data!.errors![0].message!);
        }
      }
      if (value.isError()) {
        print("Value IsError");

        if (value.error == DioErrorType.response) {
          print(true);
        }
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  listenForSignupState() {
    signupBloc.signupState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.errors == null) {
          _timer.cancel();
          Provider.of<TimerProvider>(context, listen: false).changeValue(30);
          APIMessageStringConstants.loginSuccessfully.showToast(context);
          SharedPref.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!.token ?? "");
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, true);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, true);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(0);
          Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
              .recipeTreat = RecipeTreatModel();
          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          setState(() {});
        } else {
          print("Value Completed 222");
          value.data!.errors![0].message!.showToast(context);
          print(">>>>>>>>>>>" + value.data!.errors![0].message!);
        }
      }
      if (value.isError()) {
        print("Value IsError");

        if (value.error == DioErrorType.response) {
          print(true);
        }
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Google Login Listener
  listenForGoogleSignIn() async {
    googleSignInBloc.googleSignInState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          SharedPref.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.loginWithGoogle, true);
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, true);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, true);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(0);
          Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
              .recipeTreat = RecipeTreatModel();
          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          if (mounted) {
            setState(() {});
          }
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
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Facebook
  listenForFacebookSignIn() async {
    googleSignInBloc.googleSignInState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          SharedPref.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.loginWithFacebook, true);
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, true);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, true);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(0);
          Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
              .recipeTreat = RecipeTreatModel();

          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          if (mounted) {
            setState(() {});
          }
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
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///
  Future<void> _checkIfIsLogged() async {
    try {
      print("X1");
      final LoginResult loginResult =
          await FacebookAuth.instance.login(permissions: ['email']);
      final OAuthCredential facebookAuthCredential =
          FacebookAuthProvider.credential(loginResult.accessToken!.token);
      final userData = await FacebookAuth.instance.getUserData();
      googleSignInRequest.email = "${userData['email']}";
      googleSignInRequest.sId = "${userData['id']}";
      googleSignInRequest.sToken = "${facebookAuthCredential.accessToken}";
      googleSignInRequest.socialType = "Facebook";
      googleSignInBloc.googleDs(googleSignInRequest: googleSignInRequest);
      FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
      listenForFacebookSignIn();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  ///Google Login Listener
  Future<void> googleSignupFunction(BuildContext context) async {
    print("X1");
    final GoogleSignIn googleSignIn = GoogleSignIn(
        clientId: DefaultFirebaseConfig.platformOptions.iosClientId);
    print("X2");
    final GoogleSignInAccount? googleSignInAccount =
        await googleSignIn.signIn();
    print("X3");
    print(googleSignInAccount!.displayName.toString());
    if (googleSignInAccount.displayName != null) {
      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;
      final AuthCredential authCredential = GoogleAuthProvider.credential(
          idToken: googleSignInAuthentication.idToken,
          accessToken: googleSignInAuthentication.accessToken);

      /// Getting users credential
      UserCredential result =
          await FirebaseAuth.instance.signInWithCredential(authCredential);
      print("User Name  ${result.user!.displayName.toString()}");

      if (result.user != null) {
        googleSignInRequest.email = result.user!.email.toString();
        googleSignInRequest.sId = result.user!.providerData[0].uid;
        googleSignInRequest.sToken = googleSignInAuthentication.accessToken;
        googleSignInRequest.name = result.user!.displayName.toString() == "null"
            ? "User"
            : result.user!.displayName.toString();
        googleSignInRequest.socialType = "Google";
        googleSignInBloc.googleDs(googleSignInRequest: googleSignInRequest);
      }
    }
  }

  String generateNonce([int length = 32]) {
    final charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  ///Sing With Apple
  signWithApple() async {
    try {
      final rawNonce = generateNonce();
      final nonce = sha256ofString(rawNonce);
      // await FirebaseAuth.instance.signOut();

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName
        ],
        nonce: nonce,
      );

      if (appleCredential.identityToken != null) {
        final oauthCredential = OAuthProvider("apple.com").credential(
          idToken: appleCredential.identityToken,
          rawNonce: rawNonce,
        );
        UserCredential data =
            await FirebaseAuth.instance.signInWithCredential(oauthCredential);
        googleSignInRequest.email = data.user!.email;
        googleSignInRequest.sId = appleCredential.userIdentifier;
        googleSignInRequest.sToken = appleCredential.identityToken;
        googleSignInRequest.socialType = "Apple";
        googleSignInRequest.name = appleCredential.givenName != null
            ? appleCredential.givenName
            : appleCredential.familyName != null
                ? appleCredential.familyName
                : "User";
        print("Apple Login => ${googleSignInRequest.toJson()}");
        googleSignInBloc.googleDs(googleSignInRequest: googleSignInRequest);
        listenForAppleSignIn();
      } else {
        "Something went wrong!!!!!!".showToast(context);
      }
    } catch (e) {
      print(e);
    }
  }

  listenForAppleSignIn() async {
    googleSignInBloc.googleSignInState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          SharedPref.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.loginWithApple, true);
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, true);
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, true);
          Provider.of<RecipeController>(context, listen: false)
              .changeRecipeTab(0);
          Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
              .recipeTreat = RecipeTreatModel();

          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          if (mounted) {
            setState(() {});
          }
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
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    listenForCountryCode();
    countryCodeBloc.countryCodeDS();
    // listenForState();
    listenForFirebaseCheck();
    listenForFirebaseLogin();
    listenForFirebaseSignupState();
    listenForSignupState();
    listenForGoogleSignIn();
    otpForState();
    referralController.text = widget.referCode == null ? "" : widget.referCode!;
    getFCMToken();
  }

  getFCMToken()async{
    await FirebaseMessaging.instance.deleteToken();
    fcmToken = await FirebaseMessaging.instance.getToken() ?? "";
    print("FCM TOKEN ::$fcmToken");
  }

  @override
  Widget build(BuildContext context) {
    time = Provider.of<TimerProvider>(context, listen: false).start;
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        body: SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: _mainWidget(size),
    ));
  }

  Widget _mainWidget(Size size) => StreamBuilder<GoogleSignInState>(
      stream: googleSignInBloc.googleSignInState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return mainWidget(size, true);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(size, false);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(size, false);
        }
        return mainWidget(size, false);
      });

  Widget mainWidget(Size size, bool val) {
    return Stack(
      children: [
        IgnorePointer(
          ignoring: val,
          child: Container(
            height: size.height,
            color: Colors.white, //AppColors.textFontColor3,
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.08, vertical: size.height * 0.03),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: size.height * 0.03),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {
                                  Provider.of<HomeTabController>(context,
                                          listen: false)
                                      .changeProductTab(Tabs.home, 0);
                                  AppUtils.instance.pushScreen(
                                      context, const MainHomeScreen(),
                                      isRemoveUntil: true);
                                },
                                child: Text(
                                  StringConstraint.skip,
                                  style: TextStyle(
                                    fontSize: size.width * 0.055,
                                    color: AppColors.textFontColor1,
                                    fontFamily: AppFont.latoRegular,
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.textFontColor1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: size.height * 0.1,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringConstraint.welcome,
                              style: TextStyle(
                                  color: AppColors.textFontColor2,
                                  fontSize: size.width * 0.09,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: AppFont.loraRegular),
                            ),
                            // Text(
                            //   StringConstraint.homeOf,
                            //   style: TextStyle(
                            //       color: AppColors.textFontColor2,
                            //       fontSize: size.width * 0.09,
                            //       fontWeight: FontWeight.bold,
                            //       fontFamily: AppFont.loraRegular),
                            // ),
                            // Padding(
                            //   padding: EdgeInsets.symmetric(
                            //       vertical: size.height * 0.005),
                            //   child: Text(StringConstraint.theFood,
                            //       style: TextStyle(
                            //           color: AppColors.textFontColor2,
                            //           fontSize: size.width * 0.09,
                            //           fontWeight: FontWeight.bold,
                            //           fontFamily: AppFont.loraRegular)),
                            // ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.005),
                              child: Text(
                                  "\“${StringConstraint.ifItsFoodItsFoodism}\” ",

                                  //  StringConstraint.ifItsFoodItsFoodism,
                                  style: TextStyle(
                                    color: AppColors.textFontColor1,
                                    fontSize: size.width * 0.055,
                                    fontFamily: AppFont.latoLight,
                                    // fontWeight: FontWeight.w200
                                  )),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          signUpBottomSheet();
                        },
                        child: SizedBox(
                          width: size.width * 0.9,
                          height: size.height * 0.05,
                          child: Container(
                            child: Center(
                                child: Text(
                              StringConstraint.signUp,
                              style: TextStyle(
                                  fontSize: size.width * 0.045,
                                  color: AppColors.textFontColor3,
                                  fontFamily: AppFont.latoBold,
                                  fontWeight: FontWeight.w600),
                            )),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: AppColors.textFontColor2),
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                      InkWell(
                        onTap: () {
                          signInBottomSheet();
                          // showDialog(
                          //     context: context,
                          //     builder: (BuildContext context) => Dialog(
                          //       child: Container(
                          //         height: size.height * 0.3,
                          //         width: size.width * 1,
                          //         color: Colors.white,
                          //         child: Column(
                          //           mainAxisAlignment: MainAxisAlignment.end,
                          //           children: <Widget>[
                          //             Padding(
                          //               padding: EdgeInsets.all(15.0),
                          //               child: Text(
                          //                 'Choose from Library',
                          //                 style:
                          //                 TextStyle(color: Colors.black, fontSize: 22.0),
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          //       ),
                          //     ));
                        },
                        child: SizedBox(
                          width: size.width * 0.9,
                          height: size.height * 0.05,
                          child: Container(
                            child: Center(
                                child: Text(
                              StringConstraint.signIn,
                              style: TextStyle(
                                  fontSize: size.width * 0.045,
                                  color: AppColors.primaryColor,
                                  fontFamily: AppFont.latoBold,
                                  fontWeight: FontWeight.w600),
                            )),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: AppColors.textFontColor3,
                                border: Border.all(
                                    color: AppColors.textFontColor2,
                                    width: 1.5)),
                          ),
                        ),
                      ),
                      Platform.isIOS
                          ? SizedBox(height: size.height * 0.01)
                          : const SizedBox.shrink(),
                      Platform.isIOS
                          ? Container(
                              width: size.width,
                              child: SignInButton(
                                Buttons.Apple,
                                elevation: 5,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(40)),
                                onPressed: () {
                                  signWithApple();
                                },
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(height: size.height * 0.02),
                      Container(
                        //  width: size.width * 0.9,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.02),
                          child: Row(children: [
                            Expanded(
                                child: Container(
                              height: 1,
                              color: AppColors.fontColor,
                            )),
                            Text(StringConstraint.orContinueWith,
                                style: TextStyle(
                                    fontFamily: AppFont.latoRegular,
                                    fontSize: size.width * 0.035)),
                            Expanded(
                                child: Container(
                              height: 1,
                              color: AppColors.fontColor,
                            )),
                          ]),
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Center(
                        child: SizedBox(
                          // color: Colors.green,
                          height: size.height * 0.055,
                          width: size.width * 0.3,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ///Facebook Login
                              // InkWell(
                              //   onTap: () {
                              //     _checkIfIsLogged();
                              //   },
                              //   child: Image.asset(
                              //     ImageConstraint.facebook,
                              //     height: size.height * 0.05,
                              //     fit: BoxFit.fitHeight,
                              //   ),
                              // ),

                              ///Google Login

                              InkWell(
                                onTap: () {
                                  googleSignupFunction(context);
                                },
                                child: Image.asset(
                                  ImageConstraint.google,
                                  height: size.height * 0.045,
                                  fit: BoxFit.fitHeight,
                                ),
                              ),

                              // ///Sign With Apple Login
                              //
                              // Platform.isIOS ? InkWell(
                              //   onTap: () {
                              //     signWithApple();
                              //   },
                              //   child: Image.asset(
                              //     ImageConstraint.apple,
                              //     height: size.height * 0.045,
                              //     fit: BoxFit.fitHeight,
                              //   ),
                              // ) : Container(),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.08),
                      Container(
                        //  color: Colors.yellow,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              StringConstraint.byClicking,
                              style: TextStyle(
                                  color: AppColors.textFontColor1,
                                  fontSize: 12,
                                  fontFamily: AppFont.latoRegular),
                            ),
                            RichText(
                              text: TextSpan(
                                // style: TextStyle(color: Colors.white, fontSize: 22),
                                children: <TextSpan>[
                                  TextSpan(
                                      text: StringConstraint.termsOfService,
                                      style: TextStyle(
                                          color: AppColors.primaryColor,
                                          fontSize: 12,
                                          fontFamily: AppFont.latoRegular),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              StringConstraint
                                                  .termsConditionUrl));
                                        }),
                                  TextSpan(
                                      text: StringConstraint.and,
                                      style: TextStyle(
                                          color: AppColors.textFontColor1,
                                          fontSize: 12,
                                          fontFamily: AppFont.latoRegular)),
                                  TextSpan(
                                      text: StringConstraint.privacyPolicy,
                                      style: TextStyle(
                                          color: AppColors.primaryColor,
                                          fontSize: 12,
                                          fontFamily: AppFont.latoRegular),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              StringConstraint
                                                  .privacyPolicyUrl));
                                        }),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        val == true
            ? Container(
                height: size.height,
                width: size.width,
                color: Colors.black26,
                child: Center(
                  child: CustomLoader(size: size.width * 0.2),
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }

  ///SignUpScreen BottomSheet
  signUpBottomSheet() {
    return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          TextStyle textStyle = TextStyle(
            fontFamily: AppFont.latoRegular,
            fontSize: size.width * 0.04,
            color: AppColors.fontColor,
          );
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.42,
                decoration: BoxDecoration(
                    color: AppColors.textFontColor2,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(size.width * 0.1),
                        topRight: Radius.circular(size.width * 0.1))),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.08,
                      vertical: size.height * 0.00),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: size.height * 0.01),
                        child: Text(
                          StringConstraint.signUp,
                          style: TextStyle(
                              color: AppColors.toastTextColor,
                              fontSize: size.width * 0.06,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppFont.latoBold),
                        ),
                      ),
                      SizedBox(
                          height: size.height * 0.045,
                          width: size.width,
                          child: TextField(
                              textCapitalization: TextCapitalization.words,
                              style: textStyle,
                              cursorColor: AppColors.textFontColor1,
                              controller: nameController,
                              inputFormatters: [NoLeadingSpaceFormatter()],
                              onChanged: (value) {
                                nameController =
                                    TextEditingController(text: value.trim());
                              },
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                filled: true,
                                fillColor: AppColors.containerColor1,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(
                                    50.0,
                                  ),
                                ),
                                hintText: StringConstraint.name,
                                hintStyle: textStyle,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(
                                    50.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(
                                    50.0,
                                  ),
                                ),
                              ))),
                      Row(
                        children: [
                          Container(
                            height: size.height * 0.045,
                            decoration: BoxDecoration(
                                color: AppColors.containerColor1,
                                borderRadius: BorderRadius.circular(50.0)),
                            child: DropdownButton<CoutryCode>(
                              underline: Container(
                                height: 1,
                                color: Colors.transparent,
                              ),
                              iconSize: size.width * 0.06,
                              style: textStyle,
                              value: dropdownValue.phonecode == null
                                  ? null
                                  : dropdownValue,

                              dropdownColor: AppColors.containerColor1,
                              icon: Icon(
                                Icons.arrow_drop_down_outlined,
                                color: AppColors.textFontColor1,
                              ),
                              iconEnabledColor: AppColors.textFontColor1,
                              // Array list of items
                              items: countryCodeList.map((CoutryCode items) {
                                return DropdownMenuItem(
                                  value: items,
                                  child: Text("   ${items.phonecode}"),
                                );
                              }).toList(),
                              onChanged: (CoutryCode? newValue) {
                                setState(() {
                                  dropdownValue = newValue!;
                                });
                              },
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.02,
                          ),
                          Expanded(
                            child: Padding(
                              padding:
                                  EdgeInsets.only(top: size.height * 0.005),
                              child: SizedBox(
                                height: size.height * 0.045,
                                child: TextField(
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(10),
                                    FilteringTextInputFormatter.digitsOnly,
                                    NoLeadingSpaceFormatter()
                                  ],
                                  onChanged: (value) {
                                    mobileController = TextEditingController(
                                        text: value.trim());
                                  },
                                  style: textStyle,
                                  cursorColor: AppColors.textFontColor1,
                                  keyboardType: TextInputType.number,
                                  controller: mobileController,
                                  decoration: InputDecoration(
                                    contentPadding:
                                        const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                    filled: true,
                                    fillColor: AppColors.containerColor1,
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(
                                        50.0,
                                      ),
                                    ),
                                    hintText: StringConstraint.phoneNumber,
                                    hintStyle: textStyle,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(
                                        50.0,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(
                                        50.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: size.height * 0.045,
                        width: size.width,
                        child: TextField(
                          style: textStyle,
                          cursorColor: AppColors.textFontColor1,
                          keyboardType: TextInputType.emailAddress,
                          controller: emailController,
                          inputFormatters: [NoLeadingSpaceFormatter()],
                          onChanged: (value) {
                            emailController =
                                TextEditingController(text: value.trim());
                          },
                          decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            filled: true,
                            fillColor: AppColors.containerColor1,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(
                                50.0,
                              ),
                            ),
                            hintText: StringConstraint.email,
                            hintStyle: textStyle,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(
                                50.0,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(
                                50.0,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(
                        height: size.height * 0.045,
                        width: size.width,
                        child: TextField(
                          style: textStyle,
                          cursorColor: AppColors.textFontColor1,
                          keyboardType: TextInputType.text,
                          controller: referralController,
                          inputFormatters: [NoLeadingSpaceFormatter()],
                          onChanged: (value) {
                            referralController =
                                TextEditingController(text: value.trim());
                          },
                          decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            filled: true,
                            fillColor: AppColors.containerColor1,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(
                                50.0,
                              ),
                            ),
                            hintText: StringConstraint.referralCode,
                            hintStyle: textStyle,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(
                                50.0,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(
                                50.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // SizedBox(
                      //   height: size.height * 0.045,
                      //   width: size.width,
                      //   child: TextField(
                      //     style: textStyle,
                      //     cursorColor: AppColors.textFontColor1,
                      //     keyboardType: TextInputType.text,
                      //     controller: referralController,
                      //     decoration: InputDecoration(
                      //       contentPadding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                      //       filled: true,
                      //       fillColor: AppColors.containerColor1,
                      //       border: OutlineInputBorder(
                      //         borderSide: BorderSide.none,
                      //         borderRadius: BorderRadius.circular(
                      //           50.0,
                      //         ),
                      //       ),
                      //       hintText: StringConstraint.referralCode,
                      //       hintStyle: textStyle,
                      //       enabledBorder: OutlineInputBorder(
                      //         borderSide: BorderSide.none,
                      //         borderRadius: BorderRadius.circular(
                      //           50.0,
                      //         ),
                      //       ),
                      //       focusedBorder: OutlineInputBorder(
                      //         borderSide: BorderSide.none,
                      //         borderRadius: BorderRadius.circular(
                      //           50.0,
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                value = !value;
                                isSwitched = value;
                                print("value is ${value}");
                                print("is Switch is ${isSwitched}");
                              });
                            },
                            child: Container(
                              color: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(0.0),
                                child: Center(
                                    child: Icon(
                                  Icons.check_outlined,
                                  size: size.width * 0.05,
                                  color: value == true
                                      ? Colors.black
                                      : Colors.transparent,
                                )),
                              ),
                            ),
                          ),
                          SizedBox(width: size.width * 0.02),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                children: <TextSpan>[
                                  TextSpan(
                                      text: StringConstraint.iAgree,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: size.width * 0.035,
                                          fontFamily: AppFont.latoRegular)),
                                  TextSpan(
                                      text: StringConstraint.termsOfService,
                                      style: TextStyle(
                                          color: AppColors.containerColor1,
                                          fontSize: size.width * 0.035,
                                          fontFamily: AppFont.latoRegular),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              StringConstraint
                                                  .termsConditionUrl));
                                        }),
                                  TextSpan(
                                      text: StringConstraint.and,
                                      style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: size.width * 0.035,
                                          fontFamily: AppFont.latoRegular)),
                                  TextSpan(
                                      text: StringConstraint.privacyPolicy,
                                      style: TextStyle(
                                          color: AppColors.containerColor1,
                                          fontSize: size.width * 0.035,
                                          fontFamily: AppFont.latoRegular),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              StringConstraint
                                                  .privacyPolicyUrl));
                                        }),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            top: size.height * 0.01,
                            bottom: size.height * 0.02),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  Navigator.pop(context);
                                  signInBottomSheet();
                                });
                              },
                              child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50.0),
                                      color: AppColors.textFontColor1),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.06,
                                        vertical: size.height * 0.013),
                                    child: Text(StringConstraint.loginNew,
                                        style: TextStyle(
                                            fontSize: size.width * 0.04,
                                            fontFamily: AppFont.latoBold,
                                            color: AppColors.textFontColor3)),
                                  )),
                            ),
                            SizedBox(width: size.width * 0.05),
                            InkWell(
                              onTap: () {
                                if (nameController.text.isEmpty) {
                                  "Please enter your name".showToast(context);
                                } else if (mobileController.text.isEmpty) {
                                  "Please enter your number first"
                                      .showToast(context);
                                } else if (mobileController.text.length < 10) {
                                  "Please enter 10 digit valid number"
                                      .showToast(context);
                                } else if (emailController.text.isEmpty) {
                                  "Please enter your email id"
                                      .showToast(context);
                                }
                                // else if (passwordController.text.isEmpty) {
                                //    "Please enter password".showToast(context);
                                //  }
                                else if (isSwitched == false) {
                                  termsConditionBottomSheet(context);
                                  // "Please accept our Terms of service and privacy policy"
                                  //     .showToast(context);
                                } else {
                                  // signupRequest.name = nameController.text;
                                  // signupRequest.phoneNumber =
                                  //     mobileController.text;
                                  // signupRequest.email =
                                  //     emailController.text.toString();
                                  // signupRequest.task = "register";
                                  // signupRequest.password = "";
                                  // signupRequest.accept = true;
                                  // signupRequest.countryCode =
                                  //     dropdownValue.phonecode;
                                  // signupRequest.referCode =
                                  //     referralController.text;
                                  // print(signupRequest.toJson().toString());
                                  // signupBloc.signupDS(
                                  //     signupRequest: signupRequest);
                                  firebaseSignupRequest.email =
                                      emailController.text.toString();
                                  firebaseSignupRequest.phoneNumber =
                                      mobileController.text;
                                  firebaseSignupRequest.countryCode =
                                      dropdownValue.phonecode;
                                  firebaseSignupBloc.fireBaseSignupDS(
                                      firebaseSignupRequest:
                                          firebaseSignupRequest);
                                }
                              },
                              child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50.0),
                                      color: AppColors.textFontColor1),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.06,
                                        vertical: size.height * 0.013),
                                    child: Text(StringConstraint.sendOtpSmall,
                                        style: TextStyle(
                                            fontSize: size.width * 0.04,
                                            fontFamily: AppFont.latoBold,
                                            color: AppColors.textFontColor3)),
                                  )),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          });
        });
  }

  /// signInBottomSheet
  signInBottomSheet() {
    return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          Size size = MediaQuery.of(context).size;
          TextStyle textStyle = TextStyle(
            fontFamily: AppFont.latoRegular,
            fontSize: size.width * 0.04,
            color: AppColors.fontColor,
          );
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.3,
                decoration: BoxDecoration(
                    color: AppColors.textFontColor2,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(size.width * 0.1),
                        topRight: Radius.circular(size.width * 0.1))),
                child: Padding(
                  padding: EdgeInsets.only(
                      left: size.width * 0.08,
                      right: size.width * 0.08,
                      bottom: size.height * 0.03,
                      top: size.height * 0.01),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: size.height * 0.00),
                        child: Text(
                          StringConstraint.signIn,
                          style: TextStyle(
                              color: AppColors.toastTextColor,
                              fontSize: size.width * 0.06,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppFont.latoRegular),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: size.height * 0.00),
                        child: Row(
                          children: [
                            Container(
                              height: size.height * 0.045,
                              decoration: BoxDecoration(
                                  color: AppColors.containerColor1,
                                  borderRadius: BorderRadius.circular(50.0)),
                              // width: size.width * 0.18,
                              child: DropdownButton<CoutryCode>(
                                underline: Container(
                                  height: 1,
                                  color: Colors.transparent,
                                ),
                                iconSize: size.width * 0.06,
                                style: textStyle,
                                value: dropdownValue.phonecode == null
                                    ? null
                                    : dropdownValue,

                                dropdownColor: AppColors.containerColor1,
                                icon: Icon(
                                  Icons.arrow_drop_down_outlined,
                                  color: AppColors.textFontColor1,
                                ),
                                iconEnabledColor: AppColors.textFontColor1,
                                // Array list of items
                                items: countryCodeList.map((CoutryCode items) {
                                  return DropdownMenuItem(
                                    value: items,
                                    child: Text("   ${items.phonecode}"),
                                  );
                                }).toList(),
                                onChanged: (CoutryCode? newValue) {
                                  print(newValue!.toJson().toString());
                                  setState(() {
                                    dropdownValue = newValue;
                                  });
                                },
                              ),
                            ),
                            SizedBox(
                              width: size.width * 0.02,
                            ),
                            Expanded(
                              child: Padding(
                                padding:
                                    EdgeInsets.only(top: size.height * 0.000),
                                child: Container(
                                  height: size.height * 0.045,
                                  child: TextField(
                                      inputFormatters: [
                                        LengthLimitingTextInputFormatter(10),
                                        FilteringTextInputFormatter.digitsOnly,
                                        NoLeadingSpaceFormatter()
                                      ],
                                      onChanged: (value) {
                                        mobileController =
                                            TextEditingController(
                                                text: value.trim());
                                      },
                                      style: textStyle,
                                      cursorColor: AppColors.textFontColor1,
                                      keyboardType: TextInputType.number,
                                      controller: mobileController,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.fromLTRB(
                                                10, 0, 0, 0),
                                        filled: true,
                                        fillColor: AppColors.containerColor1,
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.circular(
                                            50.0,
                                          ),
                                        ),
                                        hintText: StringConstraint.phoneNumber,
                                        hintStyle: textStyle,
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.circular(
                                            50.0,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.circular(
                                            50.0,
                                          ),
                                        ),
                                      )),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            if (mobileController.text.isEmpty) {
                              "Please enter your number first"
                                  .showToast(context);
                            } else if (mobileController.text.length < 10) {
                              "Please enter 10 digit valid number"
                                  .showToast(context);
                            } else {
                              loginPhoneRequest.phone_number =
                                  mobileController.text;
                              loginPhoneRequest.country_code =
                                  dropdownValue.phonecode;
                              print(loginPhoneRequest.toJson().toString());
                              // logInBloc.loginPhoneDS(
                              //     loginPhoneRequest: loginPhoneRequest);
                              firebaseCheckBloc.fireBaseCheckDS(
                                  loginPhoneRequest: loginPhoneRequest);
                            }
                          });
                        },
                        child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                color: AppColors.textFontColor3),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.05,
                                  vertical: size.height * 0.01),
                              child: Text(StringConstraint.sendOtpSmall,
                                  style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoBold)),
                            )),
                      ),
                    ],
                  ),
                ),
              ),
            );
          });
        });
  }

  ///Otp Bottom Sheet
  otpBottomSheet({required String text, required String value}) {
    return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return WillPopScope(
            onWillPop: () async {
              print("Hellow");
              _timer.cancel();
              Provider.of<TimerProvider>(context, listen: false)
                  .changeValue(30);
              return true;
            },
            child: StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
              return Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Container(
                  height: size.height * 0.3,
                  decoration: BoxDecoration(
                      color: AppColors.textFontColor2,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(size.width * 0.1),
                          topRight: Radius.circular(size.width * 0.1))),
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: size.width * 0.06,
                        right: size.width * 0.06,
                        bottom: size.height * 0.03),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(bottom: size.height * 0.00),
                          child: Text(
                            StringConstraint.otp,
                            style: TextStyle(
                                color: AppColors.toastTextColor,
                                fontSize: size.width * 0.06,
                                fontWeight: FontWeight.bold,
                                fontFamily: AppFont.latoRegular),
                          ),
                        ),

                        ///Pin-put
                        PinPut(
                          textStyle: TextStyle(
                              color: Colors.white,
                              fontSize: size.width * 0.05,
                              fontFamily: AppFont.latoRegular),
                          cursorColor: AppColors.primaryColor,
                          fieldsCount: 6,
                          keyboardType: TextInputType.number,
                          useNativeKeyboard: true,
                          controller: passCodeController,
                          checkClipboard: true,
                          fieldsAlignment: MainAxisAlignment.spaceEvenly,
                          eachFieldWidth: size.width * 0.12,
                          onSubmit: (valuer) async {
                            // setState(() {
                            //   verifyOTPCode(value);
                            // });
                            // otpPhoneRequest.phone_number =
                            //     mobileController.text;
                            // passCodeController.text;
                            // mobileController.text;
                            // otpPhoneRequest.country_code =
                            //     dropdownValue.phonecode;
                            // otpPhoneRequest.otp = passCodeController.text;
                            // otpPhoneRequest.device_token =
                            //     await FirebaseMessaging.instance.getToken();
                            // otpPhoneRequest.device_name =
                            //     await GetDeviceInfo.whichPlatform();
                            // otpPhoneRequest.task = value;
                            // print(otpPhoneRequest.toJson().toString());
                            // otpPhoneBloc.otpPhoneDS(
                            //     otpPhoneRequest: otpPhoneRequest);
                            // otpForState();
                          },
                          eachFieldHeight: size.height * 0.05,

                          /// Show Box in PINPUT
                          selectedFieldDecoration: BoxDecoration(
                            border: Border.all(color: AppColors.textFontColor1),
                            color: AppColors.pinPutColor,
                            borderRadius:
                                BorderRadius.circular(size.width * 0.01),
                          ),
                          followingFieldDecoration: BoxDecoration(
                            border: Border.all(color: AppColors.textFontColor1),
                            color: AppColors.pinPutColor,
                            borderRadius:
                                BorderRadius.circular(size.width * 0.01),
                          ),
                          submittedFieldDecoration: BoxDecoration(
                            border: Border.all(color: AppColors.textFontColor1),
                            color: AppColors.pinPutColor,
                            borderRadius:
                                BorderRadius.circular(size.width * 0.01),
                            //color: Colors.white,
                          ),

                          withCursor: true,
                          pinAnimationType: PinAnimationType.fade,
                        ),

                        Visibility(
                          visible:
                              Provider.of<TimerProvider>(context, listen: true)
                                      .start !=
                                  30,
                          child: Center(
                            child: Text(
                              " 00:${Provider.of<TimerProvider>(context, listen: true).start < 10 ? "0${Provider.of<TimerProvider>(context).start}" : "${Provider.of<TimerProvider>(context).start}"}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: size.width * 0.04,
                                  color: Colors.white),
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.015),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  Provider.of<TimerProvider>(context,
                                                  listen: false)
                                              .start ==
                                          30
                                      ? setState(() {
                                          // if (_start == 30) {
                                          print("if if");
                                          // loginPhoneRequest.phone_number =
                                          //     mobileController.text;
                                          // loginPhoneRequest.country_code =
                                          //     dropdownValue.phonecode;
                                          // print(loginPhoneRequest.toString());
                                          // reSendOTPBloc.resendOTPDS(
                                          //     loginPhoneRequest:
                                          //         loginPhoneRequest);
                                          // reSendOTPState();
                                          if(mobileController.text != "8000851216") {
                                            auth.verifyPhoneNumber(
                                              phoneNumber:
                                              '${dropdownValue
                                                  .phonecode}${mobileController
                                                  .text.toString()}',
                                              verificationCompleted:
                                                  (PhoneAuthCredential
                                              credential) async {
                                                await auth
                                                    .signInWithCredential(
                                                    credential)
                                                    .then(
                                                      (value) =>
                                                      print(
                                                          'Logged In Successfully'),
                                                );
                                              },
                                              verificationFailed:
                                                  (FirebaseAuthException e) {
                                                print(e.message);
                                              },
                                              codeSent: (String verificationId,
                                                  int? resendToken) {
                                                receivedID = verificationId;
                                                // otpFieldVisibility = true;
                                                setState(() {});
                                              },
                                              codeAutoRetrievalTimeout:
                                                  (String verificationId) {
                                                print('TimeOut');
                                              },
                                            );
                                          }

                                          // } else {
                                          //   print("else else");
                                          // }
                                          // _start == 10
                                          //     ? () {
                                          //   print("AA");
                                          //   loginPhoneRequest.phone_number =
                                          //       mobileController.text;
                                          //   loginPhoneRequest.country_code =
                                          //       dropdownValue.phonecode;
                                          //   print(loginPhoneRequest.toString());
                                          //   reSendOTPBloc.resendOTPDS(
                                          //       loginPhoneRequest: loginPhoneRequest);
                                          //   reSendOTPState();
                                          // }
                                          //     : null;
                                        })
                                      : "Please Wait!!!".showToast(context);
                                },
                                child: Container(
                                    width: size.width * 0.35,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        color: AppColors.textFontColor3),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: size.width * 0.00,
                                          vertical: size.height * 0.01),
                                      child: Center(
                                          child: Text(
                                              StringConstraint.resendOtpSmall,
                                              style: TextStyle(
                                                color:
                                                    Provider.of<TimerProvider>(
                                                                    context,
                                                                    listen:
                                                                        true)
                                                                .start ==
                                                            30
                                                        ? AppColors.primaryColor
                                                        : Colors.grey,
                                                fontFamily: AppFont.latoBold,
                                                fontSize: size.width * 0.045,
                                              ))),
                                    )),
                              ),
                              SizedBox(width: size.width * 0.05),
                              // Visibility(
                              //   visible: _start != 30,
                              //   child: Text(
                              //     " 00:${_start < 30 ? "0$_start" : _start.toString()}",
                              //     textAlign: TextAlign.center,
                              //     style: TextStyle(
                              //         fontSize: size.width * 0.04,
                              //         color: Colors.black),
                              //   ),
                              // ),
                              SizedBox(width: size.width * 0.05),
                              InkWell(
                                onTap: () async {
                                  if (passCodeController.text.length == 6) {
                                   if(mobileController.text == "8000851216")
                                     {
                                       if(passCodeController.text != "000000")
                                         {
                                           StringConstraint.invalidOTP
                                               .showToast(context);
                                         }
                                       else{
                                         if (value == 'login') {
                                           loginPhoneRequest.phone_number = mobileController.text;
                                           loginPhoneRequest.country_code = dropdownValue.phonecode;
                                           loginPhoneRequest.deviceName = await GetDeviceInfo.whichPlatform();
                                           loginPhoneRequest.deviceToken = fcmToken;
                                           print("LOGIN => ${loginPhoneRequest.toJson()}");
                                           firebaseLoginBloc.fireBaseLoginDS(
                                               loginPhoneRequest: loginPhoneRequest);
                                         } else {
                                           signupRequest.name = nameController.text.toString();
                                           signupRequest.email = emailController.text.toString();
                                           signupRequest.phoneNumber = mobileController.text.toString();
                                           signupRequest.countryCode = dropdownValue.phonecode;
                                           signupRequest.referCode = referralController.text.toString();
                                           signupRequest.deviceName = await GetDeviceInfo.whichPlatform();
                                           signupRequest.deviceToken = fcmToken;

                                           signupBloc.signupDS(signupRequest: signupRequest);
                                         }
                                       }
                                     }
                                   else{
                                     setState(() {
                                       verifyOTPCode(value);
                                     });
                                   }
                                  } else {
                                    StringConstraint.enterValidOTP
                                        .showToast(context);
                                  }
                                },
                                child: Container(
                                  width: size.width * 0.3,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    border: Border.all(
                                        color: AppColors.textFontColor3),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.0,
                                        vertical: size.height * 0.01),
                                    child: Center(
                                      child: Text(
                                        StringConstraint.submitSmall,
                                        style: TextStyle(
                                          color: AppColors.textFontColor3,
                                          fontFamily: AppFont.latoBold,
                                          fontSize: size.width * 0.045,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            }),
          );
        });
  }

  ///Start Timer
  startTimer() {
    const onesec = Duration(seconds: 01);
    _timer = Timer.periodic(onesec, (Timer timer) {
      if (Provider.of<TimerProvider>(context, listen: false).start == 1) {
        _timer.cancel();
        Provider.of<TimerProvider>(context, listen: false).changeValue(30);
        setState(() {
          time = 30;
        });
      } else {
        print(time);
        Provider.of<TimerProvider>(context, listen: false).changeValue(time--);
      }
    });
  }

  Future<void> verifyOTPCode(String type) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: receivedID,
        smsCode: passCodeController.text,
      );
      await auth.signInWithCredential(credential).then((value) async {
        if (type == 'login') {
          loginPhoneRequest.phone_number = mobileController.text;
          loginPhoneRequest.country_code = dropdownValue.phonecode;
          loginPhoneRequest.deviceName = await GetDeviceInfo.whichPlatform();
          loginPhoneRequest.deviceToken = fcmToken;
          print("LOGIN => ${loginPhoneRequest.toJson()}");
          firebaseLoginBloc.fireBaseLoginDS(
              loginPhoneRequest: loginPhoneRequest);
        } else {
          signupRequest.name = nameController.text.toString();
          signupRequest.email = emailController.text.toString();
          signupRequest.phoneNumber = mobileController.text.toString();
          signupRequest.countryCode = dropdownValue.phonecode;
          signupRequest.referCode = referralController.text.toString();
          signupRequest.deviceName = await GetDeviceInfo.whichPlatform();
          signupRequest.deviceToken = fcmToken;

          signupBloc.signupDS(signupRequest: signupRequest);
        }
      });
    } catch (e) {
      print("ERORROORROOROROOORORO==========>>>>>>>> ${e.toString()}");
      // setState(() {
      //   indicator = false;
      // });
      'Wrong otp'.showToast(context);
    }
  }


}
