import 'dart:async';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Main%20Display/main_home.dart';
import 'package:video_player/video_player.dart';

import '../../Constraint/shared_preferences_constraint.dart';
import '../../Utils/app_utils.dart';
import '../../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  VideoPlayerController? _videoPlayerController;
  Future<void>? _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    // SharedPref.localStorage
    //     .setString(SharedPrefConstraint.token, "MzI4Ng.6PAX0baBIHGf0CPuMtQPmnhnT6tN455sRvScGS-s1wS4itamfNPG_ZbnLY8t");
    // _videoPlayerController =
    //     VideoPlayerController.asset("assets/Image/4k.mp4");
    // _initializeVideoPlayerFuture =
    //     _videoPlayerController!.initialize().then((value) {
    //       _videoPlayerController!.play();
    //       _videoPlayerController!.setLooping(true);
    //     });
    if(routeToGo != '/chat') {
      Future.delayed(Duration(seconds: 3), () {
        // AppUtils.instance.pushScreen(context, SixMinuteWalkTest(), isRemoveUntil: true);
        // AppUtils.instance
        //     .pushScreen(context, MainHomeScreen(), isRemoveUntil: true);
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>MainHomeScreen(),), (Route<dynamic> route) => false,);
      });
    }
    // if(routeToGo != '/referralCode') {
    //     // AppUtils.instance.pushScreen(context, SixMinuteWalkTest(), isRemoveUntil: true);
    //     // AppUtils.instance
    //     //     .pushScreen(context, MainHomeScreen(), isRemoveUntil: true);
    //     Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>LoginScreen(referCode: SharedPref.localStorage.getString('referralCode')),), (Route<dynamic> route) => false,);
    //
    // }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _videoPlayerController!.dispose();
    _videoPlayerController!.removeListener(() { });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Color(0xFFF5F9F2),
        body: Center(child: Image.asset("assets/Image/SplashScreen.gif"))
    );
  }
}