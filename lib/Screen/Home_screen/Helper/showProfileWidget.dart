import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:foodism/Filter%20Utils/report_user_filter.dart';
import 'package:foodism/Screen/Blocked%20Account/bloc/bloc_user_bloc.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/block_user_request.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/block_user_response.dart';
import 'package:foodism/Screen/User_Report/model/bloc/user_report_bloc.dart';
import 'package:foodism/Screen/User_Report/model/entity/user_report_request.dart';
import 'package:foodism/Screen/User_Report/model/entity/user_report_response.dart';
import 'package:provider/provider.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Filter Utils/block_user_filter.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/bottomsheet_header.dart';
import '../../../Utils/buildRedButton.dart';
import '../../../Utils/follow_button.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/showImage.dart';
import '../../../Utils/tab_controller.dart';
import '../../../Utils/time_zone_get.dart';
import '../../Following Page/model/bloc/follow_add_bloc.dart';
import '../../Following Page/model/bloc/unfollow_add_bloc.dart';
import '../../Following Page/model/entity/follow_request.dart';
import '../../Following Page/model/entity/following_response.dart';
import '../../Following Page/model/entity/unfollow_request.dart';
import '../../Intro/Home Screen/threeDots_Intro.dart';
import '../../Login/login_screen.dart';
import '../../Profile View/user_profile_view.dart';
import 'inkwell.dart';

int? blockUser;
int? reportUser;

class ShowProfileWidget extends StatefulWidget {
  const ShowProfileWidget(
      {Key? key,
      required this.userImage,
      required this.name,
      required this.time,
      required this.createdId,
      required this.creatorName,
      this.openContainer,
      this.index
      // required this.onTap
      })
      : super(key: key);
  final String userImage;
  final String name;
  final String time;
  final String createdId;
  final String creatorName;

  // final GestureTapCallback onTap;
  final VoidCallback? openContainer;
  final String? index;

  @override
  State<ShowProfileWidget> createState() => _ShowProfileWidgetState();
}

class _ShowProfileWidgetState extends State<ShowProfileWidget> {
  /// Block User
  BlockUserBloc blockUserBloc = BlockUserBloc();
  BlockUserRequest blockUserRequest = BlockUserRequest();
  BlockUserResponse blockUserResponse = BlockUserResponse();

  ///User Report
  UserReportBloc userReportBloc = UserReportBloc();
  UserReportRequest userReportRequest = UserReportRequest();
  UserReportResponse userReportResponse = UserReportResponse();
  UnFollowRequest unFollowRequest = UnFollowRequest();

  ///WalkThrough
  ThreeDotsWalk threeDotsWalk = ThreeDotsWalk();

  ///Follow
  FollowRequest followRequest = FollowRequest();
  FollowBloc followAddBloc = FollowBloc();

  UnFollowBloc unFollowBloc = UnFollowBloc();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userReportListener();
    blockUserListener();
    followUserListener();
    unFollowUserListener();
    threeDotsWalk.createTutorial();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    userReportBloc.dispose();
    blockUserBloc.dispose();
  }

  unFollowUserListener() {
    unFollowBloc.unfollowState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0; i < StringListConstraint.followingList.length; i++) {
            if (StringListConstraint.followingList[i].id.toString() ==
                widget.createdId) {
              StringListConstraint.followingList.removeAt(i);
            }
            if (mounted) {
              setState(() {});
            }
          }
        } else if (value.data!.errors![0].message ==
            APIMessageStringConstants.unAuthorized) {
          setState(() {
            StringListConstraint.clearData();
            AppUtils.instance
                .pushScreen(context, const LoginScreen(), isRemoveUntil: true);
            StringListConstraint.clearData();
          });
        }
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  followUserListener() {
    followAddBloc.followState.listen((value) async {
      if (value.isCompleted()) {
        print(value.data);
        if (value.data!.success == true) {
        } else if (value.data!.errors![0].message ==
            APIMessageStringConstants.unAuthorized) {
          setState(() {
            StringListConstraint.clearData();
            AppUtils.instance
                .pushScreen(context, const LoginScreen(), isRemoveUntil: true);
            StringListConstraint.clearData();
          });
        }
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  userReportListener() {
    userReportBloc.userReportState.listen((value) async {
      if (value.isCompleted()) {
        value.data!.message!.showToast(context);
        if (!StringListConstraint.followingList
            .every((element) => element.id != int.parse(widget.createdId))) {
          blockUserRequest.userId = widget.createdId;
          blockUserRequest.type = "unfollow";
          blockUserBloc.blockUserDs(blockUserRequest: blockUserRequest);
        }
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  blockUserListener() {
    blockUserBloc.blockUserState.listen((value) async {
      if (value.isCompleted()) {
        unFollowRequest.followID = widget.createdId;
        unFollowBloc.followDs(unFollowRequest: unFollowRequest);

        value.data!.message!.showToast(context);
        Provider.of<APICallingController>(context, listen: false)
            .changeValue(true);
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ///Check AppWalk Through a Notify Listener
    if (Provider.of<AppWalkThroughChanger>(context, listen: true)
            .userThreeDots ==
        true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 100), () {
          threeDotsWalk.showTutorial(context);
        });
        Provider.of<AppWalkThroughChanger>(context, listen: false)
            .userProfileFilterValue(false);
      });
    }
    Size size = MediaQuery.of(context).size;

    return InkWellOverlay(
        openContainer: widget.openContainer,
        child: SizedBox(
          height: size.height * 0.08,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.005),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ShowImageProfile(widget.userImage),
                ),
              ),

              /// Owner name & Time
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ProfileConstraint().profileNameWidget(
                          size: size,
                          text: widget.name == "null"
                              ? ""
                              : widget.name.toString().toTitleCase()),
                      // Text(
                      //   widget.name == "null" ? "" : widget.name.toString(),
                      //   // .toTitleCase(),
                      //   style: TextStyle(
                      //       fontSize: size.width * 0.045,
                      //       fontFamily: AppFont.latoSemiBold),
                      // ),
                      Text(
                        timezone(widget.time),
                        style: TextStyle(
                            fontSize: size.width * 0.035,
                            fontFamily: AppFont.latoRegular,
                            color: Colors.black45),
                      ),
                    ],
                  ),
                ),
              ),

              /// Follow Icon
              getUserId() == widget.createdId.toString()
                  ? Container()
                  : StringListConstraint.followingList.every((element) =>
                          element.id != int.parse(widget.createdId))
                      ? Padding(
                          padding: EdgeInsets.only(
                              bottom: size.height * 0.02,
                              top: size.height * 0.02),
                          child: FollowButton(
                              onTap: () {
                                if (getUserToken() != "") {
                                  followRequest.followID = widget.createdId;
                                  print(followRequest.toJson().toString());
                                  followAddBloc.followDs(
                                      followRequest: followRequest);
                                  StringListConstraint.followingList.add(
                                      FollowingList(
                                          name: widget.creatorName,
                                          id: int.parse(widget.createdId)));
                                  if (mounted) {
                                    setState(() {});
                                  }
                                } else {
                                  loginOrSignupBottomSheet(context);
                                }
                              },
                              text: StringConstraint.follow),
                        )
                      : Container(),

              /// Menu Button SVG
              getUserToken() == "" || getUserId() == widget.createdId.toString()
                  ? Container()
                  : InkWell(
                      onTap: () {
                        userOptionView();
                      },
                      child: SvgPicture.asset(
                        key: widget.index.toString() == "0"
                            ? threeDotsWalk.threeDotsIntro
                            : GlobalKey(),
                        ImageConstraint.menuButton,
                        height: size.height * 0.025,
                      ),
                    ),
            ],
          ),
        ));
  }

  /// User Option
  userOptionView() {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.32,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: Column(
                children: [
                  /// USer option Heading
                  BottomSheetHeader(
                    text: StringConstraint.userOption,
                    size: size,
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),

                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15),
                              topLeft: Radius.circular(15))),
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.05),
                        child: Column(
                          children: [
                            ///Visit Profile
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                                AppUtils.instance.pushScreen(
                                    context,
                                    UserProfileView(
                                      id: widget.createdId,
                                      profileName: widget.creatorName,
                                      value: "Home",
                                    ));
                              },
                              child: SizedBox(
                                height: size.height * 0.065,
                                width: size.width,
                                child: LayoutBuilder(
                                    builder: (context, constraint) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        StringConstraint.visitProfile,
                                        style: TextStyle(
                                            fontSize: size.width * 0.042,
                                            fontFamily: AppFont.latoRegular,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        color: Colors.grey,
                                      )
                                    ],
                                  );
                                }),
                              ),
                            ),
                            Container(
                              height: 1,
                              color: Colors.grey.shade400,
                            ),

                            ///Block User
                            InkWell(
                              onTap: () {
                                userBlockView();
                              },
                              child: SizedBox(
                                height: size.height * 0.07,
                                width: size.width,
                                child: LayoutBuilder(
                                    builder: (context, constraint) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        StringConstraint.blockUser,
                                        style: TextStyle(
                                            fontSize: size.width * 0.042,
                                            fontFamily: AppFont.latoRegular,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        color: Colors.grey,
                                      )
                                    ],
                                  );
                                }),
                              ),
                            ),

                            Container(
                              height: 1,
                              color: Colors.grey.shade400,
                            ),

                            ///Report User
                            InkWell(
                              onTap: () {
                                userReportView();
                              },
                              child: SizedBox(
                                height: size.height * 0.07,
                                width: size.width,
                                child: LayoutBuilder(
                                    builder: (context, constraint) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        StringConstraint.reportUser,
                                        style: TextStyle(
                                            fontSize: size.width * 0.042,
                                            fontFamily: AppFont.latoRegular,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        color: Colors.grey,
                                      )
                                    ],
                                  );
                                }),
                              ),
                            ),
                            Container(
                              height: 1,
                              color: Colors.grey.shade400,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          });
        });
  }

  /// Block User
  userBlockView() {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return WillPopScope(
            onWillPop: () async {
              Navigator.pop(context);
              Navigator.pop(context);
              return true;
            },
            child: StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
              return Container(
                height: size.height * 0.35,
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(15),
                        topLeft: Radius.circular(15))),
                child: Column(
                  children: [
                    BottomSheetHeader(
                      text: StringConstraint.blockUser,
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(15),
                                topLeft: Radius.circular(15))),
                        child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.01),
                            child: BlockUserFilter(
                                size: size,
                                list: StringListConstraint.blockUserList)),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.015),
                      child: buildButton(
                        size: size,
                        fontSize: 0.05,
                        heightSize: 0.06,
                        widthSize: 0.9,
                        text: StringConstraint.save,
                        onTap: () {
                          if (blockUser != null) {
                            if (blockUser == 0) {
                              unFollowRequest.followID = widget.createdId;
                              unFollowBloc.followDs(
                                  unFollowRequest: unFollowRequest);
                            } else {
                              blockUserRequest.userId = widget.createdId;
                              blockUserRequest.type = blockUser == 0
                                  ? "unfollow"
                                  : blockUser == 1
                                      ? "blockallcontent"
                                      : "offensivetome";
                              blockUserBloc.blockUserDs(
                                  blockUserRequest: blockUserRequest);
                            }
                          }
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),
          );
        });
  }

  userReportView() {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return WillPopScope(
            onWillPop: () async {
              Navigator.pop(context);
              Navigator.pop(context);
              return true;
            },
            child: StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
              return Container(
                height: size.height * 0.55,
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(15),
                        topLeft: Radius.circular(15))),
                child: Column(
                  children: [
                    /// USer option Heading
                    BottomSheetHeader(
                      text: StringConstraint.reportUser,
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(15),
                                topLeft: Radius.circular(15))),
                        child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.01),
                            child: ReportUserFilter(
                                size: size,
                                list: StringListConstraint.reportUserList)),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.015),
                      child: buildButton(
                        size: size,
                        fontSize: 0.05,
                        heightSize: 0.06,
                        widthSize: 0.9,
                        text: StringConstraint.save,
                        onTap: () {
                          if (reportUser != null) {
                            userReportRequest.userId = widget.createdId;
                            userReportRequest.type = reportUser == 0
                                ? "Spam"
                                : reportUser == 1
                                    ? "Not related to foodism"
                                    : reportUser == 2
                                        ? "False symbols"
                                        : reportUser == 3
                                            ? "Harassment"
                                            : reportUser == 4
                                                ? "Plagiarized"
                                                : "Other";
                            userReportRequest.reason = "";
                            userReportBloc.userReport(
                                userReportRequest: userReportRequest);
                          }
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),
          );
        });
  }
}
