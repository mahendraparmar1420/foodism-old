import 'package:flutter/material.dart';
import 'package:foodism/Screen/Search/model/entity/profile_filter_response.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/follow_button.dart';
import '../../../Utils/getCityId.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/showImage.dart';
import '../../Following Page/model/bloc/follow_add_bloc.dart';
import '../../Following Page/model/bloc/unfollow_add_bloc.dart';
import '../../Following Page/model/entity/follow_request.dart';
import '../../Following Page/model/entity/following_response.dart';
import '../../Following Page/model/entity/unfollow_request.dart';
import '../../Home_screen/Helper/inkwell.dart';
import '../../Login/login_screen.dart';
import '../../Profile View/user_profile_view.dart';

class BuildSearchProfiles extends StatefulWidget {
  const BuildSearchProfiles({
    Key? key,
    required this.size,
    required this.profileSearch,
    required this.openContainer,
  }) : super(key: key);

  final Size size;
  final ProfileFilterData profileSearch;
  final VoidCallback openContainer;

  @override
  State<BuildSearchProfiles> createState() => _BuildSearchProfilesState();
}

class _BuildSearchProfilesState extends State<BuildSearchProfiles> {
  ///Follow
  FollowRequest followRequest = FollowRequest();
  FollowBloc followAddBloc = FollowBloc();

  ///UnFollow
  UnFollowBloc unFollowBloc = UnFollowBloc();
  UnFollowRequest unFollowRequest = UnFollowRequest();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    followUserListener();
    unFollowUserListener();
  }

  followUserListener() {
    followAddBloc.followState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
        } else if (value.data!.errors![0].message ==
            APIMessageStringConstants.unAuthorized) {
          setState(() {
            StringListConstraint.clearData();
            AppUtils.instance
                .pushScreen(context, LoginScreen(), isRemoveUntil: true);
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

  unFollowUserListener() {
    unFollowBloc.unfollowState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
        } else if (value.data!.errors![0].message ==
            APIMessageStringConstants.unAuthorized) {
          setState(() {
            StringListConstraint.clearData();
            AppUtils.instance
                .pushScreen(context, LoginScreen(), isRemoveUntil: true);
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

  @override
  Widget build(BuildContext context) {
    return InkWellOverlay(
      openContainer: widget.openContainer,
      child:
      // InkWell(
      // onTap: () {
      //   AppUtils.instance.pushScreen(
      //       context,
      //       UserProfileView(
      //         profileName: widget.profileSearch.name == null
      //             ? ""
      //             : widget.profileSearch.name.toString(),
      //         // id:"154"
      //         id: widget.profileSearch.id.toString(),
      //         value: "Search",
      //       ));
      // },
      // child:

      Container(
        height: widget.size.height * 0.1,
        width: widget.size.width,
        child: LayoutBuilder(builder: (context, constraint) {
          return Padding(
            padding: EdgeInsets.only(right: widget.size.width * 0.02),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                          height: constraint.maxHeight * 0.75,
                          // width: constraint.maxWidth * 0.16,
                          child: ShowImageProfile(
                              widget.profileSearch.userImage == null
                                  ? ""
                                  : widget.profileSearch.userImage.toString())),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: constraint.maxWidth * 0.02),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            ProfileConstraint().profileNameWidget(size: MediaQuery.of(context).size,text: widget.profileSearch.name == null
                                ? ""
                                : widget.profileSearch.name.toString().toTitleCase()),
                            widget.profileSearch.cityId != null
                                ? Text(
                              "${cityName(widget.profileSearch.cityId!)}",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black54,
                                  fontFamily: AppFont.latoRegular,
                                  fontSize: constraint.maxWidth * 0.035),
                            )
                                : Container(),
                          ],
                        ),
                      ),
                    ),
                    getUserId() == widget.profileSearch.id.toString() ? Container(): Padding(
                      padding: EdgeInsets.only(
                          right: constraint.maxWidth * 0.008,
                          bottom: constraint.maxHeight * 0.04,
                          top: constraint.maxHeight * 0.04),
                      child: StringListConstraint.followingList.every(
                              (element) =>
                          element.id != widget.profileSearch.id)
                          ? FollowButton(
                          onTap: () {
                            if (getUserToken() != "") {
                              followRequest.followID =
                                  widget.profileSearch.id.toString();
                              followAddBloc.followDs(
                                  followRequest: followRequest);
                              StringListConstraint.followingList.add(
                                  FollowingList(
                                      name: widget.profileSearch.name,
                                      id: widget.profileSearch.id));
                              if (mounted) {
                                setState(() {});
                              }
                            } else {
                              loginOrSignupBottomSheet(context);
                            }
                          },
                          text: StringConstraint.follow)
                          : UnfollowButton(
                          onTap: () {
                            if (getUserToken() != "") {
                              unFollowRequest.followID =
                                  widget.profileSearch.id.toString();
                              unFollowBloc.followDs(
                                  unFollowRequest: unFollowRequest);
                              for (int i = 0;
                              i <
                                  StringListConstraint
                                      .followingList.length;
                              i++) {
                                if (StringListConstraint
                                    .followingList[i].id ==
                                    widget.profileSearch.id) {
                                  StringListConstraint.followingList
                                      .removeAt(i);
                                }
                                if (mounted) {
                                  setState(() {});
                                }
                              }
                            } else {
                              loginOrSignupBottomSheet(context);
                            }
                          },
                          text: StringConstraint.unfollow),
                    ),
                  ],
                ),
                Container(
                  height: 1,
                  color: Colors.black54,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
