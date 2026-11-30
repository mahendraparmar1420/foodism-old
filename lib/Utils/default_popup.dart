/// File Name : default_popup.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-JAN-2022
/// Purpose : Default Popup

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Main%20Display/main_home.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Constraint/string_constraint.dart';
import 'app_utils.dart';

///Default Popup
defaultPopup(BuildContext context,String text) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
          return InkWell(
            onTap: (){
              Navigator.pop(context);
              AppUtils.instance.pushScreen(context,const MainHomeScreen(),isRemoveUntil: true,);
              },
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.1, vertical: size.height * 0.35),
              child: Container(
                  height: size.height * 0.18,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: LayoutBuilder(
                      builder: (context, constraint) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: constraint.maxHeight * 0.06,
                              horizontal: constraint.maxWidth * 0.03),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              Text(text,textAlign: TextAlign.center,style: PopUpBottomSheet.popUpTextStyle(size),),

                              IconButton(onPressed: (){
                                Navigator.pop(context);
                                AppUtils.instance.pushScreen(context,const MainHomeScreen(),isRemoveUntil: true,);
                                }, icon: Icon(Icons.check_circle,color: AppColors.textFontColor2,size: constraint.maxHeight * 0.25),)

                            ],
                          ),
                        );
                      }
                  )
              ),
            ),
          );
      });
}

