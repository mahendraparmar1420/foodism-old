import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Followers%20Screen/model/bloc/followers_bloc.dart';
import 'package:foodism/Screen/Followers%20Screen/model/entity/followers_response.dart';
import 'package:foodism/Screen/Followers%20Screen/model/state/followers_state.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/no_data_found.dart';
import '../../Utils/showImage.dart';
import '../../main.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Helper/open_container.dart';
import '../Login/login_screen.dart';
import '../Profile View/model/bloc/user_profile_subscribe_bloc.dart';
import '../Profile View/model/entity/user_profile_subscribe_response.dart';
import '../Profile View/model/state/user_profile_subscribe_state.dart';
import '../Profile View/user_profile_view.dart';

class SubScribeScreen extends StatefulWidget {
  const SubScribeScreen({Key? key, required this.id}) : super(key: key);
  final String id;


  @override
  State<SubScribeScreen> createState() => _SubScribeScreenState();
}

class _SubScribeScreenState extends State<SubScribeScreen> {
  List<ProfileSubscribeList> subscribeList = [];
  SubscribeResponse subscribeResponse = SubscribeResponse();
  final SubscribeBloc subscribeBloc = SubscribeBloc();
  USerSubscribeProfileBloc uSerSubscribeProfileBloc =
      USerSubscribeProfileBloc();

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
    super.initState();
    if (widget.id == "") {
      print("X1");
      subscribeBloc.subscribeDs();
      print("X2");
      subscribeBlocListener();
      print("x3");
    }
    if (widget.id != "") {
      uSerSubscribeProfileBloc.profileSubscribeDs(url: widget.id);
      listenForSubscribe();
    }
  }

  subscribeBlocListener() {
    subscribeBloc.subscribeState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.followingList = [];
        if (value.data!.success = true) {
          StringListConstraint.subscribeList = [];
          print("X!");
          if (value.data!.success == true) {
            print("X2");
            StringListConstraint.followingList = [];
            if (value.data!.success = true) {
              subscribeResponse = value.data!;
              print("${subscribeResponse.data!.length}");
              print("X3");
              if (mounted) {
                setState(() {});
              }
            } else {
              if (value.data!.errors![0].message ==
                  APIMessageStringConstants.unAuthorized) {
                SharedPref.localStorage.remove(SharedPrefConstraint.token);
                AppUtils.instance
                    .pushScreen(context, LoginScreen(), isRemoveUntil: true);
              }
            }
          }
          if (value.isError()) {
            StringConstraint.somethingWrong.showToast(context);
          }
        }
      }
    });
  }

  listenForSubscribe() {
    uSerSubscribeProfileBloc.profileState.listen((value) async {
      if (value.isCompleted()) {
        print("EnteredXXXXXXXXXXXXXXXXXX");
        if (value.data!.success == true) {
          subscribeList = value.data!.data!;
          if (mounted) {
            setState(() {});
          }
        }
      }
      if (value.isError()) {
        print(value.error);
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      extendBody: true,
      appBar:buildAppBar(name: StringConstraint.subscribers, context: context, size: size,backGroundColor: AppColors.scaffoldBackGroundColor,textColor: AppColors.appBarBlackText),

      // appBar: AppBarShow.appBarShow(color: Colors.white),
      // backgroundColor: AppColors.scaffoldBackGroundColor,
      body: widget.id == ""
          ? _subscribeWidget(size)
          : _subscribeProfileWidget(size),
      floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
          AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }

  subscribeWidget(Size size) {
    return
      // widget.id == "" || subscribeResponse.success != true
      //   ? widget.id != "" || subscribeList.isEmpty
      //       ?
    SingleChildScrollView(
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15)),
                      color: Colors.white),
                  child: Padding(
                    padding:
                    EdgeInsets.only(left: size.width * 0.03,right: size.width * 0.03 , bottom: size.height * 0.1),
                    child: ListView.builder(
                        shrinkWrap: true,
                        physics: BouncingScrollPhysics(),
                        itemCount: widget.id == ""
                            ? subscribeResponse.data!.length
                            : subscribeList.length,
                        itemBuilder: (context, index) {
                          return   OpenContainerWrapper(
                            profileId:  widget.id == ""
                                ? subscribeResponse.data![index].id.toString() : subscribeList[index].id.toString(),
                            profileName:  widget.id == ""
                                ? subscribeResponse.data![index].name.toString() : subscribeList[index].name.toString(),
                            value: '',
                            path: "Profile",
                            transitionType: _transitionType,
                            closedBuilder: (BuildContext _, VoidCallback openContainer) {
                              return InkWellOverlay(
                                openContainer: openContainer,
                                child:

                                SizedBox(
                                  width: size.width,
                                  height: size.height * 0.11,
                                  child:
                                  LayoutBuilder(builder: (context, constraint) {
                                    return Column(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Container(
                                          height: constraint.maxHeight * 0.9,
                                          width: constraint.maxWidth,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical:
                                                constraint.maxHeight * 0.1),
                                            child: Row(
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                  BorderRadius.circular(10),
                                                  child: Container(
                                                      height:
                                                      constraint.maxHeight * 1,
                                                      // width: constraint.maxWidth *
                                                      //     0.17,
                                                      child: ShowImageProfile(
                                                          widget.id == ""
                                                              ? subscribeResponse
                                                              .data![index]
                                                              .userimage
                                                              .toString()
                                                              : subscribeList[index]
                                                              .userimage
                                                              .toString())
                                                    // child: ShowImageProfile("https://d1txu74sc2a6pv.cloudfront.net/users/193/profile/
                                                    // child: Image.network("https://d1txu74sc2a6pv.cloudfront.net/193/profile/cl75uvk5i00014zp9ewz6brw4.jpg"),

                                                  ),
                                                ),
                                                Flexible(
                                                  child: Padding(padding: const EdgeInsets.only(
                                                      left: 5.0),child:
                                                  ProfileConstraint().profileNameWidget(size: size,text: widget.id == ""
                                                      ?subscribeResponse
                                                      .data![index].name
                                                      .toString() == "null" ? "" : subscribeResponse
                                                      .data![index].name
                                                      .toString()
                                                      : subscribeList[index]
                                                      .name
                                                      .toString() == "null" ? "" :subscribeList[index]
                                                      .name
                                                      .toString(),),),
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
                                ),
                              );
                            },
                            onClosed: _showMarkedAsDoneSnackbar,
                          );

                        }),
                  ),
                ),
              );
            // : NoDataFound(size: size)
        // : NoDataFound(size: size);
  }

  /// Product Grid View Stream Class
  Widget _subscribeWidget(Size size) => StreamBuilder<SubscribeState>(
      stream: subscribeBloc.subscribeState,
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
          return subscribeWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFound(size: size);
        }
        return subscribeWidget(size);
      });

  /// Product Grid View Stream Class
  Widget _subscribeProfileWidget(Size size) =>
      StreamBuilder<UserProfileSubscribeState>(
          stream: uSerSubscribeProfileBloc.profileState,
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
              return subscribeWidget(size);
            }
            if (snapshot.data?.isError() ?? false) {
              return NoDataFound(size: size);
            }
            return subscribeWidget(size);
          });

}
