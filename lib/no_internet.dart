
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Main%20Display/main_home.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'Constraint/color_constraint.dart';
import 'Constraint/font_constraint.dart';
import 'Utils/button_ui.dart';
import 'internet_checker.dart';

class NoInternet extends StatefulWidget {
  const NoInternet({Key? key}) : super(key: key);

  @override
  State<NoInternet> createState() => _NoInternetState();
}

class _NoInternetState extends State<NoInternet> {
  @override
  void initState() {
    super.initState();
    InternetConnectionChecker().onStatusChange.listen((event) {
      if (event == InternetConnectionStatus.connected) {
        // Navigator.pushAndRemoveUntil(
        //     context,
        //     MaterialPageRoute(builder: (context) => MainHomeScreen()),
        //         (route) => false);
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.primaryColor,
          title: Text(
            "No Internet",
            style: TextStyle(
                fontFamily: AppFont.latoRegular,letterSpacing: 0.5,
                fontSize: size.width * 0.055,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: size.height*0.02,),
              Text("Oops..!",style: TextStyle(fontFamily: AppFont.loraRegular,fontSize: size.width*0.08)),
              SizedBox(height: size.height*0.02),
              Image.asset(
                'assets/Image/nofood.jpeg',
              ),
              // SizedBox(height: defaultPadding * 2,),
              SizedBox(height: size.height*0.02,),
              Text("YOU ARE OFFLINE",style: TextStyle(fontFamily: AppFont.aboretoRegular,fontSize: size.width*0.08),),
              SizedBox(height: size.height*0.01),
              ButtonUI(
                width: size.width*0.3,
                text: "Check Again",
                textColor: Colors.white,
                cardBackgroundColor: AppColors.primaryColor,
                isIcon: false,
                onTap: () async {
                  if (await statusChecker() ==
                      InternetConnectionStatus.connected) {
                    // Navigator.pushAndRemoveUntil(
                    //     context,
                    //     MaterialPageRoute(builder: (context) => MainHomeScreen()),
                    //         (route) => false);
                    Navigator.pop(context);

                  } else {
                    "No Internet".showToast(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
