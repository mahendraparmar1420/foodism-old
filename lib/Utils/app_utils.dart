/// File Name :app_utils.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 22-JULY-2022
/// Purpose : Application Utils
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:toast/toast.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import 'custom_loader.dart';

extension StringToast on String {
  showToast(BuildContext context) {
    ToastContext().init(context);
    Toast.show(this,
        duration: 2,
        backgroundColor: AppColors.toastBackground,
        textStyle: TextStyle(
            color: AppColors.toastTextColor,
            fontFamily: AppFont.latoRegular,
            fontSize: MediaQuery.of(context).size.width * 0.04),
        gravity: Toast.center);
  }

  bool isValidEmail() {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }

  bool validatePassword() {
    String pattern = r'^(?=.*?[a-z])(?=.*?[0-9]).{6,}$';
    RegExp regExp = new RegExp(pattern);
    return regExp.hasMatch(this);
  }
}

class AppUtils {
  AppUtils._privateConstructor();

  static final AppUtils instance = AppUtils._privateConstructor();
  bool _isProgressDialogShowing = false;

  final rootScaffoldKey = GlobalKey<ScaffoldState>();

  void pushReplacementWithDelay(
    BuildContext context, {
    required Widget enterPage,
    bool shouldUseRootNavigator = false,
  }) {
    Navigator.of(context, rootNavigator: shouldUseRootNavigator)
        .pushAndRemoveUntil(
      SlideTopRouteWithDelay(page: enterPage),
      (Route<dynamic> route) => false,
    );
  }

  void pushScreen(BuildContext context, Widget enterPage,
      {bool isReplace = false, bool isRemoveUntil = false}) {
    if (isRemoveUntil) {
      Navigator.of(context).pushAndRemoveUntil(
          PageTransition(
              type: PageTransitionType.rightToLeft, child: enterPage),
          (Route<dynamic> route) => false);
    } else if (isReplace) {
      Navigator.pushReplacement(
          context,
          PageTransition(
              type: PageTransitionType.rightToLeft, child: enterPage));
    } else {
      Navigator.push(
          context,
          PageTransition(
              type: PageTransitionType.rightToLeft, child: enterPage));
    }
  }

  Route _createRoute(Widget enterPage) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => enterPage,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return child;
      },
    );
  }

  void popScreen(BuildContext context) {
    Navigator.maybePop(context);
  }

  void showMessage(String message, Color color, ScaffoldState state) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: color,
    );
  //  state.hideCurrentSnackBar(reason: SnackBarClosedReason.remove);
   // state.showSnackBar(snackBar);
    //  state.hideCurrentSnackBar(reason: SnackBarClosedReason.remove);
    // state.showSnackBar(snackBar);

  }

  void showProgress(BuildContext context) {
    if (!_isProgressDialogShowing) {
      _isProgressDialogShowing = !_isProgressDialogShowing;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return SimpleDialog(
            elevation: 0.0,
            backgroundColor: Colors.transparent,
            children: <Widget>[
              CustomLoader(
                size: 45,
              )
            ],
          );
          //return CircularProgressIndicator();
        },
      );
    }
  }

  void hideProgress(BuildContext context) {
    if (_isProgressDialogShowing) {
      _isProgressDialogShowing = !_isProgressDialogShowing;
      Navigator.of(context).pop();
    }
  }
}

class SlideTopRouteWithDelay extends PageRouteBuilder {
  final Widget page;

  SlideTopRouteWithDelay({required this.page})
      : super(
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) =>
              page,
          transitionDuration: Duration(milliseconds: 500),
          reverseTransitionDuration: Duration(milliseconds: 500),
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) =>
              FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
}
