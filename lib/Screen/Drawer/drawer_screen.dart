import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Drafts/drafts_screen.dart';
import 'package:foodism/Screen/Edit%20Profile/edit_profile.dart';
import 'package:foodism/Screen/FLP/flp_screen.dart';
import 'package:foodism/Screen/Intro/Profile/drawer_intro.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Logout/model/bloc/logout_bloc.dart';
import 'package:foodism/Screen/Logout/model/state/logout_state.dart';
import 'package:foodism/Screen/My%20Favourites/my_favourites.dart';
import 'package:foodism/Screen/Referral/referral_screen.dart';
import 'package:foodism/Screen/Settings/settings.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/custom_loader.dart';
import 'package:foodism/main.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../Constraint/image_constraint.dart';
import '../../Utils/default_firebase_config.dart';
import '../../Utils/showImage.dart';
import '../../Utils/tab_controller.dart';
import '../Policies/policies_page.dart';
import '../Support/support_page.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen(
      {Key? key,
      required this.userImage,
      required this.userName,
      required this.handleName})
      : super(key: key);
  final String userImage;
  final String userName;
  final String handleName;

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  LogOutBloc logOutBloc = LogOutBloc();
  DrawerIntro drawerIntro = DrawerIntro();

  @override
  void initState() {
    listenForLogOutState();
    drawerIntro.createTutorial();
    // if(getUserToken() != "" && SharedPref.localStorage.getBool(SharedPrefConstraint.profileTour) == true) {
    //   drawerIntro.createTutorial();
    //   Future.delayed(const Duration(milliseconds: 300), () {
    //     drawerIntro.showTutorial(context);
    //   });
    // }
    super.initState();
  }

  ///Listen For LogOut
  listenForLogOutState() {
    logOutBloc.logOutState.listen((value) async {
      print("::${value}::");
      if (value.isCompleted()) {
        print("::::${value.data!.success}::::");
        if (value.data!.success == true) {
          StringListConstraint.clearData();
          SharedPref.localStorage.clear();
          AppUtils.instance
              .pushScreen(context, LoginScreen(), isRemoveUntil: true);
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///LogOut Google
  googleLogOut() async {
    GoogleSignIn googleSignIn = GoogleSignIn(
        clientId: DefaultFirebaseConfig.platformOptions.iosClientId);
    await googleSignIn.signOut();
    logOutBloc.logOut();
  }

  ///LogOut Facebook
  facebookLogOut() async {
    await FacebookAuth.instance.logOut();
    logOutBloc.logOut();
  }

  Widget _LogOutWidget(Size size) => StreamBuilder<LogOutState>(
      stream: logOutBloc.logOutState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Container(
              color: Colors.black12,
              child: Center(child: CustomLoader(size: size.width * 0.2)));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return SizedBox.shrink();
        }
        if (snapshot.data?.isError() ?? false) {
          return SizedBox.shrink();
        }
        return SizedBox.shrink();
      });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    if (Provider.of<AppWalkThroughChanger>(context, listen: true).drawerIntro ==
        true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          print("Hello");
          drawerIntro.showTutorial(context);
        });
        Provider.of<AppWalkThroughChanger>(context, listen: false)
            .drawerIntroValue(false);
      });
    }

    return Scaffold(
      appBar: AppBarShow.appBarShow(color: Colors.white),
      body: Stack(
        children: [
          Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  child: Image.asset(
                    ImageConstraint.drawerBg,
                    height: size.height * 0.28,
                    width: size.width,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.06),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Version ${SharedPref.packageInfo.version}",
                              style: ProfileConstraint.profileKnowMoreTextStyle(
                                  size),
                            ),

                            // Image.asset(
                            //   ImageConstraint.drawerFood,
                            //   height: size.height * 0.18,
                            // ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: size.height * 0.05,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.05,
                    vertical: size.height * 0.03),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                            // width: size.width * 0.18,
                            height: size.height * 0.08,
                            child: ShowImageProfile(widget.userImage))),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.025),
                        child: Container(
                          height: size.height * 0.09,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.userName.toTitleCase(),
                                style: ProfileConstraint.profileNameTextStyle(
                                    size),
                              ),
                              Text(
                                widget.handleName,
                                style: TextStyle(
                                    fontFamily: AppFont.latoRegular,
                                    fontSize: size.width * 0.04,
                                    color: AppColors.primaryColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                        onTap: () {
                          AppUtils.instance.popScreen(context);
                        },
                        child: Icon(
                          Icons.menu,
                          size: size.width * 0.09,
                        )),
                  ],
                ),
              ),
              SizedBox(
                height: size.height * 0.05,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: StringListConstraint.drawerListName.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: size.width * 0.08,),
                    child: InkWell(
                      onTap: () {
                        if (index == 1) {
                          AppUtils.instance.pushScreen(context, DraftsScreen(),
                              isReplace: true);
                        }
                        if (index == 0) {
                          AppUtils.instance.pushScreen(context, EditProfile(),
                              isReplace: true);
                        }
                        if (index == 2) {
                          AppUtils.instance.pushScreen(context, MyFavourites(),
                              isReplace: true);
                        }
                        if (index == 3) {
                          AppUtils.instance.pushScreen(
                              context, PoliciesScreen(),
                              isReplace: true);
                        }
                        if (index == 4) {
                          // AppUtils.instance.pushScreen(context, CityScreen());
                          AppUtils.instance
                              .pushScreen(context, Settings(), isReplace: true);
                        }
                        if (index == 5) {
                          AppUtils.instance
                              .pushScreen(context, Support(), isReplace: true);
                        }

                        if (index == 6) {
                          AppUtils.instance.pushScreen(context, FlpScreen(),
                              isReplace: true);
                        }
                        if (index == 7) {
                          AppUtils.instance.pushScreen(
                              context, ReferralScreen(),
                              isReplace: true);
                        }
                        if (index == 8) {
                          if (getGoogleLogin() == true) {
                            googleLogOut();
                          } else {
                            logOutBloc.logOut();
                          }

                          // StringListConstraint.clearData();
                          // SharedPref.localStorage.clear();
                          // AppUtils.instance.pushScreen(
                          //     context, LoginScreen(),
                          //     isRemoveUntil: true);
                        }
                      },
                      child: SizedBox(
                        height: size.height * 0.07,
                        child: LayoutBuilder(builder: (context, constraint) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: constraint.maxHeight * 0.1),
                            child: SizedBox(
                              height: size.height,
                              child:
                                  LayoutBuilder(builder: (context, constraint) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: constraint.maxHeight * 0.1),
                                  child: Row(
                                    key: index == 1
                                        ? drawerIntro.draftRecipeKey
                                        : index == 2
                                            ? drawerIntro.myFavouritesKey
                                            : index == 6
                                                ? drawerIntro.fLPRecipeKey
                                                : index == 7
                                                    ? drawerIntro.referEarnKey
                                                    : GlobalKey(),
                                    children: [
                                      Image.asset(
                                          StringListConstraint
                                              .drawerListIcon[index],
                                          color: Colors.black),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: constraint.maxWidth * 0.02),
                                        child: Text(
                                          StringListConstraint
                                              .drawerListName[index],
                                          style: TextStyle(
                                              fontFamily: AppFont.loraRegular,
                                              fontWeight: FontWeight.w600,
                                              fontSize:
                                                  constraint.maxWidth * 0.055),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          );
                        }),
                      ),
                    ),
                  );
                },
              )
            ],
          ),
          _LogOutWidget(size),
        ],
      ),
    );
  }
}
