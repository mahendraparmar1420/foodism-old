import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';
import 'package:foodism/Screen/Profile%20View/model/entity/user_profile_following_response.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:provider/provider.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Constraint/string_constraint.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/no_data_found.dart';
import '../../Utils/showImage.dart';
import '../../Utils/show_host_event_bottom_sheet.dart';
import '../../Utils/tab_controller.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Helper/open_container.dart';
import '../Profile View/model/bloc/user_profile_follow_bloc.dart';
import '../Profile View/model/state/user_profile_follow_state.dart';

class FollowingScreen extends StatefulWidget {
  const FollowingScreen({Key? key, required this.id}) : super(key: key);
  final String id;

  @override
  State<FollowingScreen> createState() => _FollowingScreenState();
}

class _FollowingScreenState extends State<FollowingScreen> {
  List<FollowData> followData = [];
  USerFollowProfileBloc uSerFollowProfileBloc = USerFollowProfileBloc();
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.id != "") {
      uSerFollowProfileBloc.profileFollowDs(url: widget.id);
      listenForFollow();
    }
  }

  listenForFollow() {
    uSerFollowProfileBloc.profileState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          followData = value.data!.data!;

          if(widget.id.toString() == getUserId())
            {
              StringListConstraint.followingList = [];
              for(int i= 0 ; i< value.data!.data!.length ; i++)
                {
                  StringListConstraint.followingList.add(FollowingList(id: value.data!.data![i].id,userimage: value.data!.data![i].userimage,name: value.data!.data![i].name));
                }
            }
          if (mounted) {
            setState(() {});
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    // if (Provider.of<FollowUnFollowNotify>(context, listen: true)
    //     .modelDataList
    //     .isNotEmpty) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //
    //     for(int i = 0 ; i<Provider.of<FollowUnFollowNotify>(context, listen: false)
    //         .modelDataList.length ; i++ )
    //       {
    //         if(getUserId() == Provider.of<FollowUnFollowNotify>(context, listen: false)
    //             .modelDataList[i].id.toString())
    //           {
    //             if(Provider.of<FollowUnFollowNotify>(context, listen: false)
    //                 .modelDataList[i].type == "Follow")
    //               {
    //                 followData.add(FollowData(name: Provider.of<FollowUnFollowNotify>(context, listen: false)
    //                     .modelDataList[i].modelData!.name.toString(),userimage: Provider.of<FollowUnFollowNotify>(context, listen: false)
    //                     .modelDataList[i].modelData!.userimage.toString(),id: Provider.of<FollowUnFollowNotify>(context, listen: false)
    //                     .modelDataList[i].modelData!.id));
    //                 Provider.of<FollowUnFollowNotify>(context,listen: false).removeAtIndex(i);
    //                 if(mounted)
    //                   {
    //                     setState(() {
    //                     });
    //                   }
    //               }
    //             else{
    //               {
    //               }
    //             }
    //           }
    //       }
    //
    //   });
    // }

    return Scaffold(
      extendBody: true,
      appBar: buildAppBar(
          name: StringConstraint.following,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),

      // appBar: AppBarShow.appBarShow(color: Colors.white),
      // backgroundColor: AppColors.scaffoldBackGroundColor,
      body: _followingProfileWidget(size),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            showHostEventBottomSheet(context);
          },
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
          AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }

  /// Product Grid View Stream Class
  Widget _followingProfileWidget(Size size) =>
      StreamBuilder<UserProfileFollowState>(
          stream: uSerFollowProfileBloc.profileState,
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
              return followingWidget(size);
            }
            if (snapshot.data?.isError() ?? false) {
              return NoDataFound(size: size);
            }
            return followingWidget(size);
          });

  Widget followingWidget(Size size) {
    return SingleChildScrollView(
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15)),
              color: Colors.white),
          child: Padding(
            padding: EdgeInsets.only(
                left: size.width * 0.03,
                right: size.width * 0.03,
                bottom: size.height * 0.1),
            child: ListView.builder(
                padding: EdgeInsets.all(0),
                shrinkWrap: true,
                physics: BouncingScrollPhysics(),
                itemCount: followData.length,
                itemBuilder: (context, index) {
                  return OpenContainerWrapper(
                    profileId: followData[index].id.toString(),
                    profileName: followData[index].name.toString(),
                    value: '',
                    path: "Profile",
                    transitionType: _transitionType,
                    closedBuilder:
                        (BuildContext _, VoidCallback openContainer) {
                      return InkWellOverlay(
                        openContainer: openContainer,
                        child: SizedBox(
                          width: size.width,
                          height: size.height * 0.11,
                          child: LayoutBuilder(builder: (context, constraint) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  height: constraint.maxHeight * 0.9,
                                  width: constraint.maxWidth,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: constraint.maxHeight * 0.1),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Container(
                                              height: constraint.maxHeight * 1,
                                              // width: constraint.maxWidth *
                                              //     0.17,
                                              child: ShowImageProfile(
                                                followData[index]
                                                    .userimage
                                                    .toString(),
                                              )),
                                        ),
                                        Flexible(
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 5.0),
                                            child: ProfileConstraint()
                                                .profileNameWidget(
                                              size: size,
                                              text: followData[index]
                                                          .name
                                                          .toString() ==
                                                      "null"
                                                  ? ""
                                                  : followData[index]
                                                      .name
                                                      .toString(),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  height: constraint.maxHeight * 0.01,
                                  color: Colors.black26,
                                )
                              ],
                            );
                          }),
                          //  ),
                        ),
                      );
                    },
                    onClosed: _showMarkedAsDoneSnackbar,
                  );
                }),
          )),
    );
  }
}
