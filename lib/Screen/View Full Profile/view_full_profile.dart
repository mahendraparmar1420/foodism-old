import 'package:animations/animations.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Account/model/entity/me_response.dart';
import 'package:foodism/Screen/Followers%20Screen/followers_screen.dart';
import 'package:foodism/Screen/Following%20Page/following_screen.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';

import '../../Constraint/font_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../FLP/transaction_referral.dart';

class ViewFullProfile extends StatefulWidget {
  const ViewFullProfile(
      {Key? key,
      required this.meData,
      required this.followCount,
      required this.subscribeCount,
      required this.whereCome,
      this.rootValue,
      this.pointValue})
      : super(key: key);
  final MeData meData;
  final int followCount;
  final int subscribeCount;
  final String whereCome;
  final String? rootValue;
  final String? pointValue;

  @override
  State<ViewFullProfile> createState() => _ViewFullProfileState();
}

class _ViewFullProfileState extends State<ViewFullProfile> {
  int _current = 0;

  final ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(
          name: StringConstraint.profileDetails,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),

      //   appBar: AppBarShow.appBarShow(color: Colors.white),
      // backgroundColor: Colors.grey.shade200,
      body: WidgetMain(size),
    );
  }

  Widget WidgetMain(Size size) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(15), topLeft: Radius.circular(15)),
          color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.only(top: 15.0, left: 15, right: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// View Profile Image With Carousal Slider
              widget.meData.images!.length <= 1
                  ? AspectRatio(
                      aspectRatio: 9 / 8.2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                            "${StringConstraint.s3ProfileURL}/${widget.meData.images!.isEmpty ? "" : widget.meData.images![0].imagePath.toString()}",
                            fit: BoxFit.cover,
                            height: size.height,
                            width: size.width,
                            errorBuilder: (context, url, error) => Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.black26)),
                                child: Image.asset(
                                  ImageConstraint.prPic,
                                  height: size.height,
                                  width: size.width,
                                  fit: BoxFit.cover,
                                ))),
                      ),
                    )
                  : CarouselSlider(
                      items: widget.meData.images!.map((e) {
                        return Builder(builder: (BuildContext context) {
                          return Container(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                  "${StringConstraint.s3ProfileURL}/${e.imagePath.toString()}",
                                  fit: BoxFit.cover,
                                  height: size.height,
                                  width: size.width,
                                  errorBuilder: (context, url, error) =>
                                      Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                  color: Colors.black26)),
                                          child: Image.asset(
                                            ImageConstraint.prPic,
                                            height: size.height,
                                            width: size.width,
                                            fit: BoxFit.cover,
                                          ))),
                            ),
                          );
                        });
                      }).toList(),
                      options: CarouselOptions(
                          aspectRatio: 9 / 16,
                          viewportFraction: 1,
                          autoPlay: false,
                          autoPlayInterval: const Duration(seconds: 4),
                          autoPlayAnimationDuration:
                              const Duration(milliseconds: 900),
                          autoPlayCurve: Curves.easeInBack,
                          onPageChanged: (index, reason) {
                            setState(() {
                              _current = index;
                            });
                          },
                          height: size.height / 2.6),
                    ),

              /// Show Profile Image Index
              widget.meData.images!.length <= 1
                  ? Container(
                      width: 12.0,
                      height: 12.0,
                      margin: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 4.0),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: AppColors.appRedColor),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: widget.meData.images!.asMap().entries.map((e) {
                        return Container(
                          width: _current == e.key ? 12.0 : 5,
                          height: _current == e.key ? 12.0 : 8,
                          margin: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 4.0),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _current == e.key
                                  ? AppColors.appRedColor
                                  : Colors.grey),
                        );
                      }).toList(),
                    ),

              /// Show User Name , Handler Name ,  Subscribe Count , Following Count
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.01,
                ),
                child: Container(
                  // decoration: ComponentConstraint.greyDecoration,
                  width: size.width,
                  child: Padding(
                    padding: EdgeInsets.only(top: size.height * 0.00),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          widget.meData.name == null
                              ? ""
                              : widget.meData.name.toString().toTitleCase(),
                          style: ProfileConstraint.profileNameTextStyle(size),
                        ),
                        widget.meData.handler == null
                            ? Container()
                            : Text(
                                "@${widget.meData.handler.toString()}",
                                style:
                                    ProfileConstraint.profileHandlerTextStyle(
                                        size),
                              ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.025,
                              horizontal: size.width * 0.03),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  if (widget.subscribeCount == 0) {
                                    StringConstraint.notSubscribeYet
                                        .showToast(context);
                                  } else {
                                    AppUtils.instance.pushScreen(
                                        context,
                                        SubScribeScreen(
                                          id: widget.meData.id.toString(),
                                        ));
                                  }
                                },
                                child: Column(
                                  // mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${widget.subscribeCount}",
                                      style: ProfileConstraint
                                          .profileSubsFollowTextStyle(size),
                                    ),
                                    Text(
                                      widget.subscribeCount <= 1
                                          ? StringConstraint.subscriber
                                          : StringConstraint.subscribers,
                                      style: ProfileConstraint
                                          .profileSubsFollowTextStyle(size),
                                    ),
                                  ],
                                ),
                              ),
                              // Container(
                              //     height: size.height * 0.06,
                              //     child: DottedLine(direction: Axis.vertical)),
                              InkWell(
                                onTap: () {
                                  if (widget.followCount == 0) {
                                    StringConstraint.notFollowingYet
                                        .showToast(context);
                                  } else {
                                    AppUtils.instance.pushScreen(
                                        context,
                                        FollowingScreen(
                                          id: widget.meData.id.toString(),
                                        ));
                                  }
                                },
                                child: Column(
                                  children: [
                                    Text(
                                      "${widget.followCount}",
                                      style: ProfileConstraint
                                          .profileSubsFollowTextStyle(size),
                                    ),
                                    Text(
                                      "Following",
                                      style: ProfileConstraint
                                          .profileSubsFollowTextStyle(size),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              widget.rootValue == "Account"
                  ? Divider(color: Colors.grey, height: 1)
                  : SizedBox.shrink(),

              // Padding(
              //   padding: EdgeInsets.symmetric(
              //     vertical: size.height * 0.01,
              //   ),
              //   child: Container(
              //     //   decoration: ComponentConstraint.greyDecoration,
              //     width: size.width,
              //     child: Padding(
              //       padding: EdgeInsets.symmetric(
              //           vertical: size.height * 0.01,
              //           horizontal: size.width * 0.03),
              //       child: Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceAround,
              //         children: [
              //           Row(
              //               crossAxisAlignment: CrossAxisAlignment.center,
              //               children: [
              //                 SvgPicture.asset(
              //                   ImageConstraint.recipes,
              //                   color:
              //                   AppColors.appRedColor,
              //
              //                   width: size.width * 0.08,
              //                   height: size.height * 0.04,
              //                 ),
              //
              //                 SizedBox(width: size.width * 0.01),
              //                 Text(
              //                   "520 Recipes",
              //                   style: TextStyle(
              //                       color: Colors.black,
              //                       fontFamily: AppFont
              //                           .latoBold,
              //                       fontSize:
              //                       size.width * 0.04,
              //                       fontWeight:
              //                       FontWeight.w700),
              //                 )
              //               ]),
              //
              //           Row(
              //               crossAxisAlignment: CrossAxisAlignment.center,
              //               children: [
              //                 SvgPicture.asset(
              //                   ImageConstraint.event,
              //                   color:
              //                   AppColors.primaryColor,
              //
              //                   width: size.width * 0.08,
              //                   height: size.height * 0.04,
              //                 ),
              //
              //                 SizedBox(width: size.width * 0.01),
              //                 Text(
              //                   "10 Events",
              //                   style: TextStyle(
              //                       color: Colors.black,
              //                       fontFamily: AppFont
              //                           .latoBold,
              //                       fontSize:
              //                       size.width * 0.04,
              //                       fontWeight:
              //                       FontWeight.w700),
              //                 )
              //               ]),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
              widget.rootValue == "Account"
                  ? InkWell(
                      onTap: () {
                        AppUtils.instance
                            .pushScreen(context, TransactionReferral());
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.02,
                        ),
                        child: Container(
                          decoration: ComponentConstraint.greyDecoration,
                          width: size.width,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.01,
                                horizontal: size.width * 0.03),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              //   crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Row(children: [
                                      Icon(Icons.circle,
                                          size: size.width * 0.03,
                                          color: AppColors.primaryColor),
                                      SizedBox(width: size.width * 0.01),
                                      Text(
                                        "${widget.pointValue.toString() == "0" ? "0" : widget.pointValue.toString()} ${widget.pointValue.toString() == "0" || widget.pointValue.toString() == "1" ? "Point" : "Points"}",
                                        style: TextStyle(
                                            color: AppColors.primaryColor,
                                            fontFamily: AppFont.latoBold,
                                            fontSize: size.width * 0.04,
                                            fontWeight: FontWeight.w700),
                                      )
                                    ]),
                                  ],
                                ),
                                Text(
                                  "Encash",
                                  style: TextStyle(
                                      color: AppColors.fontColor,
                                      fontFamily: AppFont.latoBold,
                                      fontSize: size.width * 0.04,
                                      fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  : SizedBox.shrink(),
              //
              // SizedBox(height: size.height * 0.02),
              ///If About is null then hide else Show
              widget.meData.about == null
                  ? Container()
                  : Divider(color: Colors.grey, height: 1),

              ///Show About
              ///If About is null then hide else Show
              widget.meData.about == null
                  ? Container()
                  : Container(
                      //   decoration: ComponentConstraint.whiteBorderDecoration,
                      width: size.width,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.02,
                          // horizontal: size.width * 0.03
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringConstraint.about,
                              style: ProfileConstraint
                                  .profileOtherHeadingTextStyle(size),
                            ),
                            Text(
                              widget.meData.about == null
                                  ? "Nothing in the bio"
                                  : widget.meData.about.toString(),
                              //  textAlign: TextAlign.center,
                              style: ProfileConstraint
                                  .profileOtherHeadingDataTextStyle(size),
                            ),
                          ],
                        ),
                      ),
                    ),

              ///If About is Mobile Number and Email Both Hide then hide or show
              widget.whereCome != "Me" &&
                      widget.meData.mobileVisibility == 0 &&
                      widget.meData.emailVisibility == 0
                  ? Container()
                  : Divider(color: Colors.grey, height: 1),

              /// Show Mobile Number , Email Address With User Visibility
              widget.whereCome != "Me" &&
                      widget.meData.mobileVisibility == 0 &&
                      widget.meData.emailVisibility == 0
                  ? Container()
                  : Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.01,
                      ),
                      child: Container(
                        //  decoration: ComponentConstraint.greyDecoration,
                        width: size.width,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.00,
                            // horizontal: size.width * 0.03
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              widget.whereCome != "Me" &&
                                      widget.meData.mobileVisibility == 0
                                  ? Container()
                                  : Text(
                                      StringConstraint.mobileNumber,
                                      style: ProfileConstraint
                                          .profileOtherHeadingTextStyle(size),
                                    ),
                              widget.whereCome != "Me" &&
                                      widget.meData.mobileVisibility == 0
                                  ? Container()
                                  : Text(
                                      widget.meData.phNumber == null
                                          ? ""
                                          : "${widget.meData.countryCode.toString()} ${widget.meData.phNumber.toString()}",
                                      textAlign: TextAlign.center,
                                      style: ProfileConstraint
                                          .profileOtherHeadingDataTextStyle(
                                              size),
                                    ),
                              widget.whereCome == "Me"
                                  ? SizedBox(
                                      height: size.height * 0.02,
                                    )
                                  : widget.whereCome != "Me" &&
                                              widget.meData.mobileVisibility ==
                                                  0 ||
                                          widget.meData.emailVisibility == 0
                                      ? Container()
                                      : SizedBox(
                                          height: size.height * 0.02,
                                        ),
                              widget.whereCome != "Me" &&
                                      widget.meData.emailVisibility == 0
                                  ? Container()
                                  : Text(
                                      StringConstraint.email,
                                      style: ProfileConstraint
                                          .profileOtherHeadingTextStyle(size),
                                    ),
                              widget.whereCome != "Me" &&
                                      widget.meData.emailVisibility == 0
                                  ? Container()
                                  : Text(
                                      widget.meData.email.toString(),
                                      textAlign: TextAlign.center,
                                      style: ProfileConstraint
                                          .profileOtherHeadingDataTextStyle(
                                              size),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ),
              widget.meData.cityId == null &&
                      widget.meData.language == null &&
                      widget.meData.gender == null &&
                      widget.meData.dateOfBirth == null
                  ? Container()
                  : Divider(color: Colors.grey, height: 1),

              ///Show City, Language , Gender , Date Of Birth
              widget.meData.cityId == null &&
                      widget.meData.language == null &&
                      widget.meData.gender == null &&
                      widget.meData.dateOfBirth == null
                  ? Container()
                  : Container(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.00,
                        ),
                        child: Container(
                          // decoration: ComponentConstraint.whiteBorderDecoration,
                          width: size.width,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01,
                              // horizontal: size.width * 0.03
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      /// If City Not Available the hide City Label
                                      widget.meData.city == null
                                          ? Container()
                                          : Text(
                                              StringConstraint.city,
                                              style: ProfileConstraint
                                                  .profileOtherHeadingTextStyle(
                                                      size),
                                            ),

                                      /// If City Not Available the hide City Label

                                      widget.meData.city == null
                                          ? Container()
                                          : Text(
                                              widget.meData.city!.name
                                                  .toString(),
                                              textAlign: TextAlign.center,
                                              style: ProfileConstraint
                                                  .profileOtherHeadingDataTextStyle(
                                                      size),
                                            ),

                                      /// If Gender Not Available the hide Gender SizedBox
                                      widget.meData.city == null
                                          ? Container()
                                          : SizedBox(
                                              height: size.height * 0.02,
                                            ),

                                      /// If Gender Not Available the hide Gender Label

                                      widget.meData.gender == null
                                          ? Container()
                                          : Text(
                                              StringConstraint.gender,
                                              style: ProfileConstraint
                                                  .profileOtherHeadingTextStyle(
                                                      size),
                                            ),

                                      /// If Gender Not Available the hide Gender Value
                                      widget.meData.gender == null
                                          ? Container()
                                          : Text(
                                        capitalizeAllSentence(
                                          widget.meData.gender.toString(),),
                                              textAlign: TextAlign.center,
                                              style: ProfileConstraint
                                                  .profileOtherHeadingDataTextStyle(
                                                      size),
                                            ),
                                    ],
                                  ),
                                ),
                                widget.meData.language == null &&
                                        widget.meData.dateOfBirth == null
                                    ? Container()
                                    : Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            widget.meData.language == null
                                                ? Container()
                                                : Text(
                                                    StringConstraint.language,
                                                    style: ProfileConstraint
                                                        .profileOtherHeadingTextStyle(
                                                            size),
                                                  ),
                                            widget.meData.language == null
                                                ? Container()
                                                : Text(
                                                    widget.meData.language!.name
                                                        .toString(),
                                                    textAlign: TextAlign.center,
                                                    style: ProfileConstraint
                                                        .profileOtherHeadingDataTextStyle(
                                                            size),
                                                  ),
                                            widget.meData.language == null ||
                                                    widget.meData.dateOfBirth ==
                                                        null
                                                ? Container()
                                                : SizedBox(
                                                    height: size.height * 0.02,
                                                  ),
                                            widget.meData.dateOfBirth == null
                                                ? Container()
                                                : Text(
                                                    StringConstraint
                                                        .dateOfBirth,
                                                    style: ProfileConstraint
                                                        .profileOtherHeadingTextStyle(
                                                            size),
                                                  ),
                                            widget.meData.dateOfBirth == null
                                                ? Container()
                                                : Text(
                                                    gettingDateSet(widget
                                                        .meData.dateOfBirth),
                                                    textAlign: TextAlign.center,
                                                    style: ProfileConstraint
                                                        .profileOtherHeadingDataTextStyle(
                                                            size),
                                                  ),
                                          ],
                                        ),
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
              widget.meData.foodPreference == null &&
                      widget.meData.cuisinePreference!.isEmpty
                  ? Container()
                  : Divider(color: Colors.grey, height: 1),

              ///Diet Preferences , Cuisine Preferences
              // widget.meData.foodPreference == null && widget.meData.cuisinePreference!.isEmpty ? Container() :
              widget.meData.foodPreference == null &&
                      widget.meData.cuisinePreference!.isEmpty
                  ? Container()
                  : Padding(
                      padding: EdgeInsets.only(
                        top: size.height * 0.01,
                      ),
                      child: Container(
                        // decoration: ComponentConstraint.greyDecoration,
                        width: size.width,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: size.height * 0.00,
                              // left: size.width * 0.03,
                              // right: size.width * 0.03,
                              bottom: size.height * 0.02),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              widget.meData.foodPreference == null
                                  ? Container()
                                  : Text(
                                      StringConstraint.dietPreference,
                                      style: ProfileConstraint
                                          .profileOtherHeadingTextStyle(size),
                                    ),

                              widget.meData.foodPreference == null
                                  ? Container()
                                  : Padding(
                                      padding: EdgeInsets.only(
                                          top: size.height * 0.01,
                                          bottom: size.height * 0.01,
                                          right: size.width * 0.02),
                                      child: widget.meData.foodPreference ==
                                              null
                                          ? Container()
                                          : Container(
                                              // color: Colors.white,
                                              decoration: BoxDecoration(
                                                  color: Colors.grey.shade200,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20)),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal:
                                                        size.width * 0.05,
                                                    vertical:
                                                        size.height * 0.013),
                                                child: Text(
                                                  widget.meData.foodPreference!
                                                      .name
                                                      .toString(),
                                                  style: ProfileConstraint
                                                      .profileOtherHeadingDataTextStyle(
                                                          size),
                                                ),
                                              ),
                                            ),
                                    ),

                              // SizedBox(
                              //   height: size.height * 0.01,
                              // ),

                              widget.meData.cuisinePreference!.isEmpty
                                  ? Container()
                                  : Text(
                                      StringConstraint.cuisinePreference,
                                      style: ProfileConstraint
                                          .profileOtherHeadingTextStyle(size),
                                    ),
                              // ListView.builder(shrinkWrap: true,itemCount: cuisinePreferences.length,physics: NeverScrollableScrollPhysics(),itemBuilder: (context,index){
                              //   return
                              widget.meData.cuisinePreference!.isEmpty
                                  ? Container()
                                  : Container(
                                      width: size.width,
                                      child: Wrap(
                                          crossAxisAlignment:
                                              WrapCrossAlignment.start,
                                          children: widget
                                              .meData.cuisinePreference!
                                              .map(
                                                (interest) => Padding(
                                                  padding: EdgeInsets.only(
                                                      top: size.height * 0.01,
                                                      bottom:
                                                          size.height * 0.01,
                                                      right: size.width * 0.02),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: Colors
                                                            .grey.shade200,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20)),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: size
                                                                      .width *
                                                                  0.05,
                                                              vertical:
                                                                  size.height *
                                                                      0.013),
                                                      child: Text(
                                                        interest.name
                                                            .toString(),
                                                        style: ProfileConstraint
                                                            .profileOtherHeadingDataTextStyle(
                                                                size),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList()),
                                    ),

                              // })
                            ],
                          ),
                        ),
                      ),
                    )
            ],
          ),
        ),
      ),
    );
  }
}
