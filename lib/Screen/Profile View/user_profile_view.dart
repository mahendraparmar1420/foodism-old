import 'dart:io';

import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Screen/Profile%20View/model/bloc/user_profile_bloc.dart';
import 'package:foodism/Screen/Profile%20View/model/state/user_profile_state.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/buildElevatedButton.dart';
import '../../Utils/follow_button.dart';
import '../../Utils/loginOrSignup.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/show_host_event_bottom_sheet.dart';
import '../../Utils/tab_controller.dart';
import '../../chatModule/chat_screen.dart';
import '../../main.dart';
import '../../no_data_found.dart';
import '../Account/model/entity/me_response.dart';
import '../Account/recipe_view_widget_account.dart';
import '../Account/treat_view_widget.dart';
import '../Following Page/model/bloc/follow_add_bloc.dart';
import '../Following Page/model/bloc/unfollow_add_bloc.dart';
import '../Following Page/model/entity/follow_request.dart';
import '../Following Page/model/entity/following_response.dart';
import '../Following Page/model/entity/unfollow_request.dart';
import '../Home_screen/Events/model/bloc/event_list_bloc.dart';
import '../Home_screen/Events/model/entity/event_list_request.dart';
import '../Home_screen/Events/model/entity/event_list_response.dart';
import '../Home_screen/Events/model/state/event_list_state.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Helper/open_container.dart';
import '../Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_response.dart';
import '../Home_screen/Recipes/model/state/recipe_list_state.dart';
import '../Home_screen/Treats/model/bloc/treat_list_bloc.dart';
import '../Home_screen/Treats/model/entity/treat_list_request.dart';
import '../Home_screen/Treats/model/entity/vlog_list_reponse.dart';
import '../Home_screen/Treats/model/state/treat_list_state.dart';
import '../Login/login_screen.dart';

class UserProfileView extends StatefulWidget {
  const UserProfileView({
    Key? key,
    this.id,
    required this.profileName,
    required this.value,
    // this.openContainer,
    // this.navigator
  }) : super(key: key);
  final String? id;
  final String profileName;
  final String value;

  // final VoidCallback? openContainer;

//  final String? navigator;

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView>
    with SingleTickerProviderStateMixin {
  bool tabOne = true;
  bool host = true;
  bool iconCheck = false;

  TextEditingController searchController = TextEditingController();
  FocusNode myFocusNode = FocusNode();

  ///USer Data
  USerProfileBloc uSerProfileBloc = USerProfileBloc();
  MeData meData = MeData();

  ///Follow
  FollowRequest followRequest = FollowRequest();
  FollowBloc followAddBloc = FollowBloc();

  ///UnFollow
  UnFollowBloc unFollowBloc = UnFollowBloc();
  UnFollowRequest unFollowRequest = UnFollowRequest();
  ScrollController _scrollController = ScrollController();
  ScrollController _scrollControllerEvent = ScrollController();
  ScrollController _treatScrollController = ScrollController();

  RecipeListBloc recipeListBloc = RecipeListBloc();
  RecipeListRequest recipeListRequest = RecipeListRequest();
  List<RecipeList> recipeListUser = [];
  int pageCount = 0;
  int EventPageCount = 0;
  int? totalRecipe;

  int? totalEvent;

  EventListBloc eventListBloc = EventListBloc();
  EventListRequest eventListRequest = EventListRequest();
  List<EventDataList> eventListMain = [];
  TabController? _tabController;

  TreatListBloc treatListBloc = TreatListBloc();
  TreatListRequest treatListRequest = TreatListRequest();
  List<TreatListData> treatListMain = [];
  int? totalTreat;
  int treatPageCount = 0;

  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  final iconList = <IconData>[
    Icons.home,
    Icons.search,
    Icons.add_business,
    Icons.account_circle,
  ];

  int? blockUser, reportUser;

  @override
  void initState() {
    super.initState();
    uSerProfileBloc.profileDs(url: widget.id.toString());
    listenForProfile();
    followUserListener();
    unFollowUserListener();
    getData();
    // getEventData();
    // getTreatData();
    _scrollController.addListener(_scrollListener);
    // _scrollControllerEvent.addListener(_scrollListenerEvent);
    // _treatScrollController.addListener(_treatScrollListener);

    _tabController = TabController(vsync: this, length: 1, initialIndex: 0);
    _tabController!.addListener(() {
      searchController = TextEditingController(text: "");
      FocusManager.instance.primaryFocus?.unfocus();
      if (_tabController!.index == 0) {
        recipeListUser.clear();
        pageCount = 0;
        getData();
      }
      // else if (_tabController!.index == 1) {
      //   eventListMain.clear();
      //   EventPageCount = 0;
      //   getEventData();
      // } else {
      //   treatListMain.clear();
      //   treatPageCount = 0;
      //   getTreatData();
      // }
    });
  }

  getData() {
    pageCount = pageCount + 1;
    recipeListRequest.limit = "10";
    recipeListRequest.page = pageCount.toString();
    recipeListRequest.order = "created_at";
    recipeListRequest.userId = widget.id.toString();
    recipeListRequest.search = searchController.text;
    recipeListBloc.recipeListDS(recipeListRequest: recipeListRequest);
    recipeListBlocListen();
  }

  getEventData() {
    EventPageCount = EventPageCount + 1;
    eventListRequest.limit = "10";
    eventListRequest.page = EventPageCount.toString();
    eventListRequest.userId = host == true ? widget.id.toString() : null;
    eventListRequest.userInterestedEvent =
        host == false ? widget.id.toString() : null;
    eventListRequest.search = searchController.text;
    eventListRequest.event_type = [];
    eventListRequest.order = "u2c";
    eventListBloc.eventListDs(eventListRequest: eventListRequest);
    eventListenerBloc();
  }

  getTreatData() {
    treatPageCount = treatPageCount + 1;
    treatListRequest.page = treatPageCount.toString();
    treatListRequest.limit = "10";
    treatListRequest.search = searchController.text;
    treatListRequest.userId = widget.id.toString();
    print(treatListRequest.toJson().toString());
    treatListBloc.treatListDs(treatListRequest: treatListRequest);
    vlogListBlocListen();
  }

  _scrollListener() {
    if (_scrollController.position.atEdge) {
      if (_scrollController.position.pixels != 0) {
        if (recipeListUser.length <
            (totalRecipe == null ? 0 : int.parse(totalRecipe.toString()))) {
          getData();
        }
      }
    }
  }

  _scrollListenerEvent() {
    if (_scrollControllerEvent.position.atEdge) {
      if (_scrollControllerEvent.position.pixels != 0) {
        if (eventListMain.length <
            (totalEvent == null ? 0 : int.parse(totalEvent.toString()))) {
          getEventData();
        }
      }
    }
  }

  _treatScrollListener() {
    if (_treatScrollController.position.atEdge) {
      if (_treatScrollController.position.pixels != 0) {
        if (treatListMain.length <
            (totalTreat == null ? 0 : int.parse(totalTreat.toString()))) {
          getTreatData();
        }
      }
    }
  }

  recipeListBlocListen() {
    recipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          totalRecipe = value.data!.meta!.total!.toInt();
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (recipeListUser
                .every((element) => element.id != value.data!.data![i].id)) {
              recipeListUser.add(value.data!.data![i]);
            }
          }
          setState(() {});
        } else {
          setState(() {});
          totalRecipe = 0;
        }
      }
    });
  }

  listenForProfile() {
    uSerProfileBloc.profileState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          meData = value.data!.data!;
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          }
        }
      }
      if (value.isError()) {
        print(value.error);
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// treat listener
  vlogListBlocListen() {
    treatListBloc.treatState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          totalTreat = value.data!.meta!.total!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (treatListMain
                .every((element) => element.id != value.data!.data![i].id)) {
              treatListMain.add(value.data!.data![i]);
            }
          }
          if (mounted) {
            setState(() {});
          }
        } else {
          totalTreat = 0;
          setState(() {});
        }
      }
      if (value.isError()) {
        print("value error is ${value.isError}");
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  eventListenerBloc() {
    eventListBloc.eventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.data!.isNotEmpty) {
          totalEvent = value.data!.data!.meta!.total!.toInt();
          for (int i = 0; i < value.data!.data!.data!.length; i++) {
            if (eventListMain.every(
                (element) => element.id != value.data!.data!.data![i].id)) {
              eventListMain.add(value.data!.data!.data![i]);
            }
          }
          setState(() {});
        } else {
          totalEvent = 0;
          setState(() {});
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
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

  /// Event Stream Class
  Widget _EventWidget(Size size) => StreamBuilder<EventListState>(
      stream: eventListBloc.eventState,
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
          return EventWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return EventWidget(size);
      });

  /// Recipe Stream Class
  Widget _RecipeWidget(Size size) => StreamBuilder<RecipeListState>(
      stream: recipeListBloc.recipeState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return recipeListUser.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : RecipeWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return RecipeWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return RecipeWidget(size);
      });

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarShow.appBarShow(color: AppColors.scaffoldBackGroundColor),
      backgroundColor: AppColors.scaffoldBackGroundColor,
      extendBody: true,

      ///Old Coding as Old Design
      body: meData.id == null &&
              totalRecipe == null &&
              totalEvent == null &&
              totalTreat == null
          ? ListView.separated(
              itemCount: 5,
              shrinkWrap: true,
              itemBuilder: (context, index) => const NewsCardSkelton(),
              separatorBuilder: (context, index) =>
                  const SizedBox(height: defaultPadding),
            )
          : Column(
              children: [
                _userProfileView(size),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      meData.id == null
                          ? Container()
                          : Container(
                              decoration: ComponentConstraint.whiteDecoration,
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: size.height * 0.02),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width: size.width,
                                          //  color: Colors.yellow,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.03),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    width: size.width,
                                                    // height: size.height * 0.115,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        ///Name , Button ,
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: ProfileConstraint()
                                                                  .profileNameWidget(
                                                                      size:
                                                                          size,
                                                                      text: meData
                                                                          .name),
                                                            ),
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.035,
                                                              child: getUserId() ==
                                                                      widget.id
                                                                  ? Container()
                                                                  : StringListConstraint.followingList.every((element) =>
                                                                          element
                                                                              .id !=
                                                                          meData
                                                                              .id)
                                                                      ? FollowButton(
                                                                          onTap:
                                                                              () {
                                                                            if (getUserToken() !=
                                                                                "") {
                                                                              followRequest.followID = meData.id.toString();
                                                                              print(followRequest.toJson().toString());
                                                                              followAddBloc.followDs(followRequest: followRequest);
                                                                              StringListConstraint.followingList.add(FollowingList(name: meData.name, id: meData.id));
                                                                              // if (mounted) {
                                                                              setState(() {});
                                                                              // }
                                                                            } else {
                                                                              loginOrSignupBottomSheet(context);
                                                                            }
                                                                          },
                                                                          text: StringConstraint
                                                                              .follow)
                                                                      : UnfollowButton(
                                                                          onTap:
                                                                              () {
                                                                            if (getUserToken() !=
                                                                                "") {
                                                                              unFollowRequest.followID = meData.id.toString();
                                                                              unFollowBloc.followDs(unFollowRequest: unFollowRequest);
                                                                              for (int i = 0; i < StringListConstraint.followingList.length; i++) {
                                                                                if (StringListConstraint.followingList[i].id == meData.id) {
                                                                                  StringListConstraint.followingList.removeAt(i);
                                                                                }
                                                                                // if (mounted) {
                                                                                setState(() {});
                                                                                // }
                                                                              }
                                                                            } else {
                                                                              loginOrSignupBottomSheet(context);
                                                                            }
                                                                          },
                                                                          text:
                                                                              StringConstraint.unfollow),
                                                            ),
                                                            SizedBox(),
                                                          ],
                                                        ),

                                                        SizedBox(),
                                                        meData.handler == null
                                                            ? SizedBox()
                                                            : ProfileConstraint()
                                                                .profileHandlerWidget(
                                                                    size: size,
                                                                    text: meData
                                                                        .handler),
                                                        ProfileConstraint()
                                                            .profileAboutWidget(
                                                                size: size,
                                                                text: meData
                                                                    .about),

                                                        OpenContainerWrapper(
                                                          path: "UserProfile",
                                                          transitionType:
                                                              _transitionType,
                                                          closedBuilder:
                                                              (BuildContext _,
                                                                  VoidCallback
                                                                      openContainer) {
                                                            return InkWellOverlay(
                                                                openContainer:
                                                                    openContainer,
                                                                child: ProfileConstraint()
                                                                    .knowMoreWidget(
                                                                        size));
                                                          },
                                                          subscribeCount: meData
                                                              .follower!.length,
                                                          followCount: meData
                                                              .following!
                                                              .length,
                                                          meData: meData,
                                                          whereCome:
                                                              "Another User",
                                                          onClosed:
                                                              _showMarkedAsDoneSnackbar,
                                                        ),

                                                        // ProfileConstraint()
                                                        //     .profilePointShowWidget(
                                                        //         size: size, text: "520"),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                    width: size.width * 0.05),
                                                OpenContainerWrapper(
                                                  path: "UserProfile",
                                                  transitionType:
                                                      _transitionType,
                                                  closedBuilder:
                                                      (BuildContext _,
                                                          VoidCallback
                                                              openContainer) {
                                                    return InkWellOverlay(
                                                      openContainer:
                                                          openContainer,
                                                      child: Container(
                                                        height:
                                                            size.height * 0.115,
                                                        // width: size.width * 0.25,
                                                        // width: size.width * 0.2,
                                                        child:
                                                            ProfileConstraint()
                                                                .imageWidget(
                                                          size: size,
                                                          image: meData.images!
                                                                  .isEmpty
                                                              ? ""
                                                              : "${StringConstraint.s3ProfileURL}/${meData.images![0].imagePath.toString()}",
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  subscribeCount:
                                                      meData.follower!.length,
                                                  followCount:
                                                      meData.following!.length,
                                                  meData: meData,
                                                  whereCome: "Another User",
                                                  onClosed:
                                                      _showMarkedAsDoneSnackbar,
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(15),
                                topLeft: Radius.circular(15)),
                            color: Colors.white,
                            boxShadow: [
                              new BoxShadow(
                                color: Colors.black,
                                blurRadius: 2.0,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                child: TabBar(
                                  indicatorColor: Colors.transparent,
                                  labelColor: Colors.black,
                                  indicatorSize: TabBarIndicatorSize.label,
                                  controller: _tabController!,
                                  tabs: [
                                    Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: size.height * 0.02,
                                          ),
                                          child: Image.asset(
                                            _tabController!.index == 0
                                                ? ImageConstraint.recipeOrange
                                                : ImageConstraint.recipeBlack,
                                            width: size.width * 0.08,
                                            height: size.height * 0.04,
                                          ),
                                        ),
                                        SizedBox(
                                          height: size.height * 0.005,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.all(
                                            size.height * 0.003,
                                          ),
                                          child: Container(
                                            color: _tabController!.index == 0
                                                ? AppColors.primaryColor
                                                : Colors.transparent,
                                            height: 2,
                                            width: size.width * 0.12,
                                          ),
                                        ),
                                        Text(
                                            "${totalRecipe == 0 ? "0" : totalRecipe} ${totalRecipe == 0 || totalRecipe == 1 ? "Recipe" : "Recipes"}",
                                            style: _tabController!.index == 0
                                                ? ProfileConstraint
                                                    .profileRecEventZeroTextStyle(
                                                        size)
                                                : ProfileConstraint
                                                    .profileRecEventOneTextStyle(
                                                        size)),
                                      ],
                                    ),
                                    // Column(
                                    //   children: [
                                    //     Padding(
                                    //       padding: EdgeInsets.only(
                                    //         top: size.height * 0.02,
                                    //       ),
                                    //       child: Image.asset(
                                    //           _tabController!.index == 1
                                    //               ? ImageConstraint.eventOrange
                                    //               : ImageConstraint.eventBlack,
                                    //           width: size.width * 0.08,
                                    //           height: size.height * 0.035),
                                    //     ),
                                    //     SizedBox(
                                    //       height: size.height * 0.005,
                                    //     ),
                                    //     Padding(
                                    //       padding: EdgeInsets.all(
                                    //         size.height * 0.003,
                                    //       ),
                                    //       child: Container(
                                    //         color: _tabController!.index == 1
                                    //             ? AppColors.primaryColor
                                    //             : Colors.transparent,
                                    //         height: 2,
                                    //         width: size.width * 0.12,
                                    //       ),
                                    //     ),
                                    //     Text(
                                    //       "${totalEvent == 0 ? "0" : totalEvent} ${totalEvent == 0 || totalEvent == 1 ? "Event" : "Events"}",
                                    //       style: _tabController!.index == 1
                                    //           ? ProfileConstraint
                                    //               .profileRecEventZeroTextStyle(
                                    //                   size)
                                    //           : ProfileConstraint
                                    //               .profileRecEventOneTextStyle(
                                    //                   size),
                                    //     )
                                    //   ],
                                    // ),
                                    //
                                    // ///Treat
                                    // Column(
                                    //   children: [
                                    //     Padding(
                                    //       padding: EdgeInsets.only(
                                    //         top: size.height * 0.02,
                                    //       ),
                                    //       child: Image.asset(
                                    //           _tabController!.index == 2
                                    //               ? ImageConstraint.treatOrange
                                    //               : ImageConstraint.treatBlack,
                                    //           width: size.width * 0.08,
                                    //           height: size.height * 0.035),
                                    //     ),
                                    //     SizedBox(
                                    //       height: size.height * 0.005,
                                    //     ),
                                    //     Padding(
                                    //       padding: EdgeInsets.all(
                                    //         size.height * 0.003,
                                    //       ),
                                    //       child: Container(
                                    //         color: _tabController!.index == 2
                                    //             ? AppColors.primaryColor
                                    //             : Colors.transparent,
                                    //         height: 2,
                                    //         width: size.width * 0.12,
                                    //       ),
                                    //     ),
                                    //     Text(
                                    //       "${totalTreat == 0 ? "0" : totalTreat} ${"Treats"}",
                                    //       style: _tabController!.index == 2
                                    //           ? ProfileConstraint
                                    //               .profileRecEventZeroTextStyle(
                                    //                   size)
                                    //           : ProfileConstraint
                                    //               .profileRecEventOneTextStyle(
                                    //                   size),
                                    //     )
                                    //   ],
                                    // )
                                  ],
                                ),
                              ),
                              Expanded(
                                child: TabBarView(
                                  physics: PageScrollPhysics(),
                                  controller: _tabController,
                                  children: [
                                    ///TabBar one
                                    _RecipeWidget(size),

                                    // /// TabBar Two
                                    // Container(
                                    //   child: SingleChildScrollView(
                                    //     child: Column(
                                    //       mainAxisAlignment:
                                    //           MainAxisAlignment.center,
                                    //       children: [
                                    //         Container(
                                    //           color: AppColors.lightRed,
                                    //           height: size.height * 0.07,
                                    //           child: Row(
                                    //             mainAxisAlignment:
                                    //                 MainAxisAlignment
                                    //                     .spaceEvenly,
                                    //             children: [
                                    //               /// Host
                                    //               SizedBox(
                                    //                 width: size.width * 0.3,
                                    //                 child: BuildElevatedRounded(
                                    //                     text: StringConstraint
                                    //                         .host,
                                    //                     onTap: () {
                                    //                       setState(() {
                                    //                         host = true;
                                    //                         EventPageCount = 0;
                                    //                         eventListMain
                                    //                             .clear();
                                    //                         getEventData();
                                    //                       });
                                    //                     },
                                    //                     background: host == true
                                    //                         ? AppColors
                                    //                             .appRedColor
                                    //                         : Colors.white,
                                    //                     textColor: host == true
                                    //                         ? Colors.white
                                    //                         : Colors.black,
                                    //                     whichData:
                                    //                         StringConstraint
                                    //                             .recipes),
                                    //               ),
                                    //
                                    //               /// Interested
                                    //               SizedBox(
                                    //                 width: size.width * 0.35,
                                    //                 child: BuildElevatedRounded(
                                    //                     text: StringConstraint
                                    //                         .interested,
                                    //                     onTap: () {
                                    //                       setState(() {
                                    //                         host = false;
                                    //                         EventPageCount = 0;
                                    //                         eventListMain
                                    //                             .clear();
                                    //                         getEventData();
                                    //                       });
                                    //                     },
                                    //                     background:
                                    //                         host == false
                                    //                             ? AppColors
                                    //                                 .appRedColor
                                    //                             : Colors.white,
                                    //                     textColor: host == false
                                    //                         ? Colors.white
                                    //                         : Colors.black,
                                    //                     whichData:
                                    //                         StringConstraint
                                    //                             .recipes),
                                    //               ),
                                    //             ],
                                    //           ),
                                    //         ),
                                    //
                                    //         /// All Build List
                                    //         host == true
                                    //             ? _EventWidget(size)
                                    //             : _EventWidget(size),
                                    //       ],
                                    //     ),
                                    //   ),
                                    // ),
                                    //
                                    // ///Treat
                                    // _TreatWidget(size),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),

      ///Floating Button
      floatingActionButton: Visibility(
        visible: MediaQuery.of(context).viewInsets.bottom == 0.0,
        child: FloatingActionButton(
            onPressed: () {
              showHostEventBottomSheet(context);
            },
            backgroundColor: AppColors.appRedColor,
            child: const Icon(Icons.add)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      ///BottomNavigation Bar
      bottomNavigationBar:
          AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
    //  );
  }

  Widget _userProfileView(Size size) => StreamBuilder<UserProfileState>(
      stream: uSerProfileBloc.profileState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return userProfileView(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return userProfileView(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return userProfileView(size);
      });

  Widget userProfileView(Size size) {
    return SizedBox(
      height: size.height * 0.085,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              AppUtils.instance.popScreen(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: Icon(
                Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios,
                size: size.width * 0.08,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          Expanded(
              child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
            child: Container(
              height: size.height * 0.05,
              decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(20.0),
                  color: Colors.white),
              child: TextFormField(
                  style: ProfileConstraint.searchTextStyle(size),
                  controller: searchController,
                  focusNode: myFocusNode,
                  cursorColor: Colors.grey,
                  inputFormatters: [
                    NoLeadingSpaceFormatter(),
                    FilteringTextInputFormatter.deny(REGEX_EMOJI),
                  ],
                  // textAlign: TextAlign.,
                  decoration: const InputDecoration(
                    prefix: Text("  "),
                    suffixIcon: Icon(
                      Icons.search,
                      color: Colors.black,
                    ),
                    hintText: "Search through profile",
                    border: InputBorder.none,
                  ),
                  onFieldSubmitted: (value) {
                    print(searchController.text);
                    if (_tabController!.index == 0) {
                      recipeListUser.clear();
                      pageCount = 0;
                      getData();
                    }
                    if (_tabController!.index == 0) {
                      eventListMain.clear();
                      EventPageCount = 0;
                      getEventData();
                    } else {
                      treatListMain.clear();
                      treatPageCount = 0;
                      getTreatData();
                    }
                    FocusManager.instance.primaryFocus?.unfocus();
                    setState(() {});
                  }),
            ),
          )),
          InkWell(
            onTap: () {
              print("P1");
              if (meData.chatid!.isNotEmpty) {
                print("p2");
                for (int i = 0; i < meData.chatid!.length; i++) {
                  print("p3");
                  if (getUserId() == meData.chatid![i].userId.toString() ||
                      getUserId() == meData.chatid![i].receiverId.toString()) {
                    print("if");
                    var a = meData.chatid![i].chatId.toString();
                    print("chat id is ${a}");
                    print(
                        " if user id is ${meData.chatid![i].userId.toString()}");
                    print(
                        "if rec id is ${meData.chatid![i].receiverId.toString()}");
                    AppUtils.instance.pushScreen(
                        context,
                        ChatScreen(
                          userName: meData.name.toString(),
                          chatId: a,
                          receiverId: meData.id.toString(),
                        ));
                    return;
                  } else if (getUserId() !=
                          meData.chatid![i].userId.toString() &&
                      getUserId() != meData.chatid![i].receiverId.toString()) {
                    print("else if");
                    print(
                        "else if  user Name is ${meData.chatid![i].userId.toString()}");
                    print(
                        "else if  rec id is ${meData.chatid![i].receiverId.toString()}");
                    AppUtils.instance.pushScreen(
                        context,
                        ChatScreen(
                          userName: meData.name.toString(),
                          chatId: "null",
                          receiverId: meData.id.toString(),
                        ));
                  }
                }
              } else {
                print("else");
                AppUtils.instance.pushScreen(
                    context,
                    ChatScreen(
                      userName: meData.name.toString(),
                      chatId: "null",
                      receiverId: meData.id.toString(),
                    ));
              }
            },
            child: Padding(
              padding: EdgeInsets.only(right: size.width * 0.02),
              child: Image.asset(
                ImageConstraint.chat,
                // color: AppColors.textFontColor2,
                width: size.width * 0.08,
                // color: AppColors.textFontColor3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Treat Stream Class
  Widget _TreatWidget(Size size) => StreamBuilder<treatListState>(
      stream: treatListBloc.treatState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return treatListMain.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : TreatWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return TreatWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return TreatWidget(size);
      });

  /// Event Widget
  EventWidget(Size size) {
    return eventListMain.isEmpty
        ? NoDataFoundColumn(text: StringConstraint.noDataFound)
        : ListView.separated(
            controller: _scrollControllerEvent,
            itemCount: eventListMain.length,
            shrinkWrap: true,
            physics: BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return UpcomingEventsView(
                eventDataList: eventListMain[index],
                size: size,
                showUpcoming: false,
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(
                height: size.height * 0.01,
              );
            },
          );
  }

  /// Treat Widget
  TreatWidget(Size size) {
    return treatListMain.isEmpty
        ? SingleChildScrollView(
            child: Container(
              height: size.height * 0.4,
              child: NoDataFoundColumn(text: StringConstraint.noDataFound),
            ),
          )
        : Container(
            child: Container(
                color: Colors.white,
                height: size.height * 0.6,
                padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.02,
                    horizontal: size.height * 0.01),
                child: GridView.builder(
                  controller: _treatScrollController,
                  physics: BouncingScrollPhysics(),
                  itemCount: treatListMain.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: MediaQuery.of(context).size.width /
                          (MediaQuery.of(context).size.height / 2.2),
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0),
                  itemBuilder: (BuildContext context, int index) {
                    return OpenContainerWrapper(
                      path: "Treats",
                      transitionType: _transitionType,
                      closedBuilder:
                          (BuildContext _, VoidCallback openContainer) {
                        return AccountTreatViewWidget(
                          openContainer: openContainer,
                          index: index,
                          size: size,
                          treatList: treatListMain[index],
                        );
                      },
                      onClosed: _showMarkedAsDoneSnackbar,
                      treatId: treatListMain[index].id.toString(),
                      treatName: treatListMain[index].title.toString(),
                    );
                  },
                )),
          );
  }

  /// Recipe Widget
  RecipeWidget(Size size) {
    return recipeListUser.isEmpty
        ? SingleChildScrollView(
            child: Container(
                height: size.height * 0.4,
                child: NoDataFoundColumn(text: StringConstraint.noDataFound)))
        : Container(
            color: Colors.white,
            // height: size.height * 0.6,
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.02, horizontal: size.height * 0.01),
            child: GridView.builder(
              controller: _scrollController,
              physics: BouncingScrollPhysics(),
              itemCount: recipeListUser.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: MediaQuery.of(context).size.width /
                      (MediaQuery.of(context).size.height / 2.2),
                  crossAxisSpacing: size.width * 0.02,
                  mainAxisSpacing: size.height * 0.01),
              itemBuilder: (BuildContext context, int index) {
                return OpenContainerWrapper(
                  path: "Recipe",
                  transitionType: _transitionType,
                  closedBuilder: (BuildContext _, VoidCallback openContainer) {
                    return AccountViewRecipeWidget(
                      openContainer: openContainer,
                      recipeList: recipeListUser[index],
                      whichPlace: "Other",
                    );
                  },
                  onClosed: _showMarkedAsDoneSnackbar,
                  type: recipeListUser[index].recipeType.toString(),
                  recipeName: recipeListUser[index].name.toString(),
                  recipeId: recipeListUser[index].id.toString(),
                );
                // InkWell(
                //   onTap: () async {
                //     AppUtils.instance.pushScreen(
                //         context,
                //         RecipeViewDetailed(
                //           type: recipeListUser[index].recipeType.toString(),
                //           recipeId: recipeListUser[index].id.toString(),
                //           recipeName: recipeListUser[index].name.toString(),
                //         ));
                //   },
                //   child: Stack(children: [
                //     Container(
                //       decoration: BoxDecoration(
                //           color: Colors.grey.shade300,
                //           borderRadius: BorderRadius.all(Radius.circular(10))),
                //     ),
                //     Stack(children: [
                //       Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           Container(
                //               height: size.height * 0.15,
                //               width: size.width,
                //               child: ClipRRect(
                //                 borderRadius:
                //                     BorderRadius.all(Radius.circular(10)),
                //                 child: ViewImage(
                //                   url:
                //                       "${recipeListUser[index].coverPhoto.toString()}",
                //                 ),
                //               )),
                //           Flexible(
                //             child: Padding(
                //               padding: const EdgeInsets.all(8.0),
                //               child: Text(
                //                 recipeListUser[index].name.toString(),
                //                 maxLines: 1,
                //                 style: TextStyle(
                //                     fontFamily: AppFont.cooperMdBT,
                //                     fontSize: size.width * 0.04),
                //               ),
                //             ),
                //           )
                //         ],
                //       ),
                //       Stack(
                //         children: [
                //           recipeListUser[index].recipeType == "Video"
                //               ? Container(
                //                   decoration: BoxDecoration(
                //                     borderRadius:
                //                         BorderRadius.all(Radius.circular(10)),
                //                   ),
                //                   height: size.height * 0.15,
                //                   width: size.width,
                //                   child: Center(
                //                     child: Container(
                //                         decoration: BoxDecoration(
                //                             color: Colors.white60,
                //                             borderRadius:
                //                                 BorderRadius.circular(5)),
                //                         child: Padding(
                //                             padding: EdgeInsets.symmetric(
                //                                 horizontal: size.width * 0.001),
                //                             child: Icon(
                //                               Icons.play_circle_outlined,
                //                               size: size.width * 0.12,
                //                             ))),
                //                   ))
                //               : Container(),
                //         ],
                //       )
                //     ])
                //   ]));
              },
            ));
  }
}
