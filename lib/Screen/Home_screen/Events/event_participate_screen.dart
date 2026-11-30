import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/model/bloc/participate_list_bloc.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/participate_list_state.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/appbar_global.dart';
import '../../../Utils/follow_button.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/no_data_found.dart';
import '../../../Utils/showImage.dart';
import '../../Following Page/model/bloc/follow_add_bloc.dart';
import '../../Following Page/model/entity/follow_request.dart';
import '../../Following Page/model/entity/following_response.dart';
import '../../Login/login_screen.dart';
import 'model/entity/participate_list_response.dart';

class EventParticipateScreen extends StatefulWidget {
  final String id;

  const EventParticipateScreen({Key? key, required this.id}) : super(key: key);

  @override
  State<EventParticipateScreen> createState() => _EventParticipateScreenState();
}

class _EventParticipateScreenState extends State<EventParticipateScreen> {
  ParticipateListBloc participateListBloc = ParticipateListBloc();
  List<ParticipateData> participateList = [];
  FollowingResponse followingResponse = FollowingResponse();
  FollowRequest followRequest = FollowRequest();
  FollowBloc followingBloc = FollowBloc();

  @override
  void initState() {
    participateListBloc.addParticipantDs(id: widget.id);
    participateDataListener();
    followUserListener();
    super.initState();
  }

  /// treat listener
  participateDataListener() {
    participateListBloc.participateListState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          participateList = value.data!.data!;
        } else {}
      }
      if (value.isError()) {
        // StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  followUserListener() {
    followingBloc.followState.listen((value) async {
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
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(
          name: StringConstraint.participateList,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: Container(
        decoration: ComponentConstraint.whiteBorderDecoration,
        child: _mainWidget(size),
      ),
    );
  }

  /// Product Grid View Stream Class
  Widget _mainWidget(Size size) => StreamBuilder<ParticipateListState>(
      stream: participateListBloc.participateListState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return ListView.separated(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) => const NewsCardSkelton(),
            separatorBuilder: (context, index) =>
                const SizedBox(height: defaultPadding),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFound(size: size);
        }
        return mainWidget(size);
      });

  Widget mainWidget(Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: participateList.length,
          itemBuilder: (context, index) {
            return Container(
              height: size.height * 0.1,
              width: size.width,
              child: LayoutBuilder(builder: (context, constraint) {
                return Padding(
                  padding: EdgeInsets.only(right: size.width * 0.02),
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
                                    participateList[index].userImage == null
                                        ? ""
                                        : participateList[index]
                                            .userImage
                                            .toString())),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: constraint.maxWidth * 0.02),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ProfileConstraint().profileNameWidget(
                                      size: MediaQuery.of(context).size,
                                      text: participateList[index].fullName ==
                                              null
                                          ? ""
                                          : participateList[index]
                                              .fullName
                                              .toString()
                                              .toTitleCase()),
                                ],
                              ),
                            ),
                          ),
                          getUserId() ==
                                  participateList[index].userId.toString()
                              ? Container()
                              : Padding(
                                  padding: EdgeInsets.only(
                                      right: constraint.maxWidth * 0.008,
                                      bottom: constraint.maxHeight * 0.04,
                                      top: constraint.maxHeight * 0.04),
                                  child: StringListConstraint.followingList
                                          .every((element) =>
                                              element.id !=
                                              participateList[index].userId)
                                      ? FollowButton(
                                          onTap: () {
                                            if (getUserToken() != "") {
                                              followRequest.followID =
                                                  participateList[index]
                                                      .userId
                                                      .toString();
                                              followingBloc.followDs(
                                                  followRequest: followRequest);
                                              StringListConstraint.followingList
                                                  .add(FollowingList(
                                                      name:
                                                          participateList[index]
                                                              .fullName
                                                              .toString(),
                                                      id: participateList[index]
                                                          .userId));
                                              if (mounted) {
                                                setState(() {});
                                              }
                                            } else {
                                              loginOrSignupBottomSheet(context);
                                            }
                                          },
                                          text: StringConstraint.follow)
                                      : Container()),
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
            );
          }),
    );
  }
}
