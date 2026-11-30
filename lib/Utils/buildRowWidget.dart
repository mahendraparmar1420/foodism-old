import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class buildRowWidget extends StatelessWidget {
  const buildRowWidget({
    Key? key,
    required this.size,
    required this.onTap,
    required this.image,
    required this.text,
  }) : super(key: key);

  final Size size;
  final GestureTapCallback onTap;
  final String image;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.075,
      width: size.width,
      child: LayoutBuilder(builder: (context, constraint) {
        return InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: constraint.maxHeight * 0.73,
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.lightRed,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: constraint.maxWidth * 0.02,
                              vertical: constraint.maxHeight * 0.1),
                          child: Image.asset(
                            image,
                            height: constraint.maxHeight * 0.75,
                            // width: constraint.maxWidth * 0.1,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                        child: Padding(
                      padding: EdgeInsets.only(left: size.width * 0.045),
                      child: Text(text,
                          style: TextStyle(
                              fontSize: constraint.maxWidth * 0.05,
                              fontFamily: AppFont.latoRegular,
                              fontWeight: FontWeight.w600)),
                    )),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.black87,
                      size: constraint.maxWidth * 0.08,
                    )
                  ],
                ),
              ),
              SizedBox(
                height: constraint.maxHeight * 0.25,
              ),
              Container(
                height: constraint.maxHeight * 0.02,
                width: constraint.maxWidth,
                color: Colors.black26,
              ),
            ],
          ),
        );
      }),
    );
  }
}

class buildTwoColumnWidget extends StatelessWidget {
  const buildTwoColumnWidget({
    Key? key,
    required this.size,
    required this.onTap,
    required this.image,
    required this.text1,
    required this.text2,
  }) : super(key: key);

  final Size size;
  final GestureTapCallback onTap;
  final String image;
  final String text1;
  final String text2;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.09,
      width: size.width,
      child: LayoutBuilder(builder: (context, constraint) {
        return InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: constraint.maxHeight * 0.75,
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.lightRed,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: constraint.maxWidth * 0.02,
                            vertical: constraint.maxHeight * 0.1),
                        child: Image.asset(
                          image,
                          height: constraint.maxHeight * 0.7,
                          width: constraint.maxWidth * 0.1,
                        ),
                      ),
                    ),
                    Expanded(
                        child: Padding(
                      padding: EdgeInsets.only(
                          left: size.width * 0.04, top: size.height * 0.0025),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(text1,
                              style: TextStyle(
                                  fontSize: constraint.maxWidth * 0.055,
                                  fontFamily: AppFont.latoRegular)),
                          Text(text2,
                              style: TextStyle(
                                  fontSize: constraint.maxWidth * 0.048,
                                  color: Colors.black45,
                                  fontFamily: AppFont.latoRegular)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
              SizedBox(
                height: constraint.maxHeight * 0.2,
              ),
              Container(
                height: constraint.maxHeight * 0.02,
                width: constraint.maxWidth,
                color: Colors.black26,
              ),
            ],
          ),
        );
      }),
    );
  }
}

class buildSwitchRowWidget extends StatelessWidget {
  const buildSwitchRowWidget(
      {Key? key,
      required this.size,
      required this.onTap,
      required this.image,
      required this.text,
      required this.onToggle,
      required this.status})
      : super(key: key);

  final Size size;
  final GestureTapCallback onTap;
  final Function(bool?) onToggle;
  final String image;
  final String text;
  final bool status;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.075,
      width: size.width,
      child: LayoutBuilder(builder: (context, constraint) {
        return InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: constraint.maxHeight * 0.73,
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.lightRed,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: constraint.maxWidth * 0.02,
                              vertical: constraint.maxHeight * 0.1),
                          child: Image.asset(
                            image,
                            height: constraint.maxHeight * 0.75,
                            width: constraint.maxWidth * 0.1,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                        child: Padding(
                      padding: EdgeInsets.only(left: size.width * 0.045),
                      child: Text(text,
                          style: TextStyle(
                              fontSize: constraint.maxWidth * 0.05,
                              fontFamily: AppFont.latoRegular,
                              fontWeight: FontWeight.w600)),
                    )),
                    FlutterSwitch(
                      activeColor: Colors.green.withOpacity(0.5),
                      activeToggleColor: Colors.green,
                      inactiveColor: AppColors.appRedColor.withOpacity(0.5),
                      inactiveToggleColor: AppColors.appRedColor,
                      width: constraint.maxWidth * 0.17,
                      height: constraint.maxHeight * 0.6,
                      valueFontSize: 25.0,
                      toggleSize: constraint.maxWidth * 0.07,
                      value: status,
                      showOnOff: false,
                      onToggle: onToggle,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: constraint.maxHeight * 0.25,
              ),
              Container(
                height: constraint.maxHeight * 0.02,
                width: constraint.maxWidth,
                color: Colors.black26,
              ),
            ],
          ),
        );
      }),
    );
  }
}
