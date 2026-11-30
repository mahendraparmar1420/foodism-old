import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:rxdart/rxdart.dart';
import '../Constraint/color_constraint.dart';
import '../Constraint/string_constraint.dart';
import '../Utils/app_utils.dart';
import '../Utils/custom_loader.dart';
import 'base_view.dart';

abstract class BaseStatefulWidgetState<T extends StatefulWidget>
    extends State<T>
    implements BaseView {
  final subscriptions = CompositeSubscription();
  late ThemeData baseTheme;
  bool shouldShowProgress = false;
  bool shouldHaveSafeArea = true;
  final rootScaffoldKey = GlobalKey<ScaffoldState>();
  late Size screenSize;
  bool isShow = false;
  bool isEnableButton = true;

  @override
  void didChangeDependencies() {
    baseTheme = Theme.of(context);
    screenSize = MediaQuery
        .of(context)
        .size;
    SchedulerBinding.instance.addPostFrameCallback((_) =>
        setState(() {
          isShow = true;
        }));
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void onError(String errorMessageKey) {
    // do nothing
  }

  @override
  void showError(String errorMessage,
      ScaffoldState state, {
        Color color = Colors.red,
      }) {
  //  AppUtils.instance.showMessage(errorMessage, color, state);
  }

  @override
  void showMessage(String message,
      ScaffoldState state, {
        Color color = Colors.blue,
      }) {
  //  AppUtils.instance.showMessage(message, color, state);
  }



  @override
  void hideProgress() {
    AppUtils.instance.hideProgress(context);
  }

  @override
  void showProgress() {
    AppUtils.instance.showProgress(context);
  }

  void showProgressDialogue() {
    showDialog(
      context: context,
      builder: (context) =>
          Dialog(
            child: Wrap(
              children: <Widget>[
                Container(
                  margin: const EdgeInsets.all(16),
                  child: Row(
                    children: <Widget>[
                      InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: CustomLoader(size: 45,)),
                      Container(
                        margin: const EdgeInsets.only(
                          left: 12,
                        ),
                        child: Text(
                          StringConstraint.appName,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
      barrierDismissible: false,
    );
  }

  void showAlert(String title, String description, Widget child,
      GestureTapCallback callback) {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(17),
              ),
            ),
            actionsPadding: EdgeInsets.zero,
            contentPadding: EdgeInsets.zero,
            insetPadding: const EdgeInsets.symmetric(horizontal: 35.0),
            backgroundColor: baseTheme.dialogBackgroundColor,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                heightBox(32.0),
                if(title.isNotEmpty)Text(
                  title,
                  // style: dialogTitleTextStyleBold(baseTheme),
                  overflow: TextOverflow.ellipsis,
                ),
                if(title.isNotEmpty)heightBox(24.0),
                if(description.isNotEmpty)Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 60.0),
                  child: Text(
                    description,
                    // style: dialogDescriptionTextStyle(baseTheme),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 5,
                    textAlign: TextAlign.center,
                  ),
                ),
                heightBox(27.0),
                // ImageButton(
                //   imagePath: BTN_NEXT,
                //   onTap: () {
                //     Navigator.pop(context);
                //     callback();
                //   },
                // ),
                child,
              ],
            ),
          ),
      barrierDismissible: false,
    );
  }

  void showCustomDialog({required Widget content, bool barrierDismissible = false}) {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(17),
              ),
            ),
            actionsPadding: EdgeInsets.zero,
            contentPadding: EdgeInsets.zero,
            insetPadding: const EdgeInsets.symmetric(horizontal: 35.0),
            backgroundColor: baseTheme.dialogBackgroundColor,
            content: content,
          ),
      barrierDismissible: barrierDismissible,
    );
  }

  void pushAndClearStack(BuildContext context, {
    required Widget enterPage,
    bool shouldUseRootNavigator = false,
  }) {

    // Navigator.of(context, rootNavigator: shouldUseRootNavigator)
    //     .pushAndRemoveUntil(
    //     SlideLeftRoute(page: enterPage), (Route<dynamic> route) => false);
  }

  // void pushReplacementWithDelay(BuildContext context, {
  //   required Widget enterPage,
  //   bool shouldUseRootNavigator = false,
  // }) {
  //   rootScaffoldKey.currentState!.hideCurrentSnackBar();
  //   Navigator.of(context, rootNavigator: shouldUseRootNavigator)
  //       .pushAndRemoveUntil(
  //     SlideTopRouteWithDelay(page: enterPage), (Route<dynamic> route) => false,
  //   );
  // }

  // void pushWithDelay(BuildContext context, {
  //   @required Widget enterPage,
  //   bool shouldUseRootNavigator = false,
  //   Function callback,
  // }) {
  //   rootScaffoldKey.currentState.hideCurrentSnackBar();
  //   Navigator.of(context, rootNavigator: shouldUseRootNavigator)
  //       .push(
  //     SlideTopRouteWithDelay(page: enterPage),
  //   )
  //       .then((value) {
  //     callback?.call(value);
  //   });
  // }



  Widget heightBox(double height) {
    return SizedBox(
      height: height,
    );
  }

  Widget widthBox(double width) {
    return SizedBox(
      width: width,
    );
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  @protected
  @mustCallSuper
  Widget build(BuildContext context) {
    return Scaffold(
      key: rootScaffoldKey,
      extendBody: false,
      backgroundColor: Theme
          .of(context)
          .backgroundColor,
      appBar: buildAppBar(context),
      drawer: buildDrawer(context),
      body: buildBody(context),
      bottomNavigationBar: buildBottomNavigationBar(context),
      // floatingActionButton: buildFloatingActionButton(context),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  @protected
  AppBar buildAppBar(BuildContext context) {
    return AppBar();
  }

  Widget buildBody(BuildContext context);

  Widget buildDrawer(BuildContext context) {
    return const Drawer();
  }

  // Widget buildFloatingActionButton(BuildContext context) {
  //   return null;
  // }

  Widget buildBottomNavigationBar(BuildContext context) {
    return BottomNavigationBar(items: []);
  }
}
