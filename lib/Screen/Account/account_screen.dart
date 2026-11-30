import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Screen/Account/model/state/me_state.dart';
import 'package:foodism/Screen/Account/recipe_view_widget_account.dart';
import 'package:foodism/Screen/Account/treat_view_widget.dart';
import 'package:foodism/Screen/Followers%20Screen/followers_screen.dart';
import 'package:foodism/Screen/Following%20Page/following_screen.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/event_list_state.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/bloc/delete_recipe_bloc.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_list_state.dart';
import 'package:foodism/Screen/Intro/Profile/account_intro.dart';
import 'package:foodism/Screen/Intro/Profile/profile_drawer_intro.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/buildElevatedButton.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/tab_controller.dart';
import '../../main.dart';
import '../../no_data_found.dart';
import '../Drawer/drawer_screen.dart';
import '../FLP/model/bloc/getUserBalance_bloc.dart';
import '../FLP/model/entity/getUserBalanceResponse.dart';
import '../FLP/transaction_referral.dart';
import '../Home_screen/Events/model/bloc/event_list_bloc.dart';
import '../Home_screen/Events/model/entity/event_list_request.dart';
import '../Home_screen/Events/model/entity/event_list_response.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Helper/open_container.dart';
import '../Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_response.dart';
import '../Home_screen/Treats/model/bloc/treat_list_bloc.dart';
import '../Home_screen/Treats/model/entity/treat_list_request.dart';
import '../Home_screen/Treats/model/entity/vlog_list_reponse.dart';
import '../Home_screen/Treats/model/state/treat_list_state.dart';
import 'model/bloc/me_bloc.dart';
import 'model/entity/me_response.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen>
    with SingleTickerProviderStateMixin {
  MeData profileData = MeData();
  MeBloc meBloc = MeBloc();
  FocusNode myFocusNode = FocusNode();
  TextEditingController searchController = TextEditingController();

  TabController? _tabController;
  bool host = true;
  int? blockUser, reportUser;

  listenForMeState() {
    meBloc.meState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          profileData = value.data!.data!;
          if (mounted) {
            setState(() {});
          }

          ///Intro
          if (SharedPref.localStorage
                  .getBool(SharedPrefConstraint.profileTour) ==
              true) {
            Future.delayed(
                Duration.zero, profileDrawerIntro.showTutorial(context));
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
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  DeleteRecipeBloc deleteRecipeBloc = DeleteRecipeBloc();

  /// Delete recipe
  listenForDelete(int id) {
    deleteRecipeBloc.deleteRecipe.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          if (mounted) {
            for (int i = 0; i < recipeListMain.length; i++) {
              if (recipeListMain[i].id == id) {
                recipeListMain.removeAt(i);
                totalRecipe = int.parse(totalRecipe.toString()) - 1;
              }
            }
            setState(() {});
          }
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  int pageCount = 0;
  int eventPageCount = 0;
  int treatPageCount = 0;
  final ScrollController _scrollController = ScrollController();
  final ScrollController _scrollControllerEvent = ScrollController();
  final ScrollController _treatScrollController = ScrollController();

  final ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  RecipeListBloc recipeListBloc = RecipeListBloc();
  RecipeListRequest recipeListRequest = RecipeListRequest();
  List<RecipeList> recipeListMain = [];
  EventListBloc eventListBloc = EventListBloc();
  EventListRequest eventListRequest = EventListRequest();
  List<EventDataList> eventListMain = [];
  UserBalanceBloc userBalanceBloc = UserBalanceBloc();
  GetUserBalance getUserBalance = GetUserBalance();

  TreatListBloc treatListBloc = TreatListBloc();
  TreatListRequest treatListRequest = TreatListRequest();
  List<TreatListData> treatListMain = [];
  int? totalTreat;

  bool iconCheck = false;
  int? totalRecipe;
  int? totalEvent;
  ProfileDrawerIntro profileDrawerIntro = ProfileDrawerIntro();
  AccountIntro accountIntro = AccountIntro();

  void _showMarkedAsDoneSnackBar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  getTreatData() {
    treatPageCount = treatPageCount + 1;
    treatListRequest.page = treatPageCount.toString();
    treatListRequest.limit = "10";
    treatListRequest.search = searchController.text;
    treatListRequest.userId = getUserId();
    treatListBloc.treatListDs(treatListRequest: treatListRequest);
    vlogListBlocListen();
  }

  getData() {
    pageCount = pageCount + 1;
    recipeListRequest.limit = "10";
    recipeListRequest.page = pageCount.toString();
    recipeListRequest.order = "created_at";
    recipeListRequest.userId = getUserId();
    recipeListRequest.search = searchController.text;
    recipeListBloc.recipeListDS(recipeListRequest: recipeListRequest);
    recipeListBlocListen();
  }

  getEventData() {
    eventPageCount = eventPageCount + 1;
    eventListRequest.limit = "10";
    eventListRequest.page = eventPageCount.toString();
    eventListRequest.myinterestedevent =
        host == false ? "myinterestedevent" : null;
    eventListRequest.myEvent = host == true ? "myevent" : null;
    eventListRequest.event_type = [];
    eventListRequest.order = "u2c";
    eventListRequest.search = searchController.text;
    eventListBloc.eventListDs(eventListRequest: eventListRequest);
    eventListenerBloc();
  }

  _scrollListener() {
    if (_scrollController.position.atEdge) {
      if (_scrollController.position.pixels != 0) {
        if (recipeListMain.length <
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
            (totalTreat == null ? 0 : int.parse(totalEvent.toString()))) {
          getTreatData();
        }
      }
    }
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
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  recipeListBlocListen() {
    recipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          totalRecipe = value.data!.meta!.total!.toInt();
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (recipeListMain
                .every((element) => element.id != value.data!.data![i].id)) {
              recipeListMain.add(value.data!.data![i]);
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
          setState(() {});
          totalEvent = 0;
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getBalanceListener() {
    userBalanceBloc.getUserBalanceState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          getUserBalance = value.data!.data!;
          Provider.of<GetBalanceController>(context, listen: false)
              .changeBalance(getUserBalance.totalAvailableFLPPoints);
          SharedPref.localStorage.setInt(SharedPrefConstraint.userBalance,
              value.data!.data!.totalAvailableFLPPoints!);
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// Event Stream Class
  Widget _eventWidget(Size size) => StreamBuilder<EventListState>(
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
          return eventWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return eventWidget(size);
      });

  /// Recipe Stream Class
  Widget _recipeWidget(Size size) => StreamBuilder<RecipeListState>(
      stream: recipeListBloc.recipeState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return recipeListMain.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : recipeWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return recipeWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return recipeWidget(size);
      });

  /// Treat Stream Class
  Widget _treatWidget(Size size) => StreamBuilder<treatListState>(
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
              : treatWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return treatWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return treatWidget(size);
      });

  /// Recipe Stream Class
  Widget _accountState(Size size) => StreamBuilder<MeState>(
      stream: meBloc.meState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return SizedBox(
              height: size.height * 0.2,
              child: Center(child: CustomLoader(size: size.width * 0.2)));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return accountState(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return accountState(size);
        }
        return accountState(size);
      });

  @override
  void initState() {
    super.initState();
    meBloc.me();
    listenForMeState();
    profileDrawerIntro.createTutorial();
    accountIntro.createTutorial();
    getData();
    // getEventData();
    // getTreatData();
    userBalanceBloc.getUserBalanceDS();
    getBalanceListener();
    _scrollController.addListener(_scrollListener);
    // _scrollControllerEvent.addListener(_scrollListenerEvent);
    // _treatScrollController.addListener(_treatScrollListener);

    _tabController = TabController(vsync: this, length: 1, initialIndex: 0);
    _tabController!.addListener(() {
      // setState(() {
      //   _selectedIndex = _tabController!.index;
      // });
      searchController = TextEditingController(text: "");
      FocusManager.instance.primaryFocus?.unfocus();
      if (_tabController!.index == 0) {
        recipeListMain.clear();
        pageCount = 0;
        getData();
      }
      // else if (_tabController!.index == 1) {
      //   eventListMain.clear();
      //   eventPageCount = 0;
      //   getEventData();
      // } else {
      //   treatListMain.clear();
      //   treatPageCount = 0;
      //   getTreatData();
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    if (Provider.of<AppWalkThroughChanger>(context, listen: true)
            .accountWalkIntro ==
        true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          accountIntro.showTutorial(context);
        });
        Provider.of<AppWalkThroughChanger>(context, listen: false)
            .accountIntroValue(false);
      });
    }

    return profileData.id == null &&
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
              _accountState(size),
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(size.width * 0.05),
                      topRight: Radius.circular(size.width * 0.05),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 4.0,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      TabBar(
                        controller: _tabController!,
                        // ..addListener(() {
                        //   setState(() {});
                        //   searchController =
                        //       TextEditingController(text: "");
                        //   FocusManager.instance.primaryFocus?.unfocus();
                        //   if (_tabController!.index == 0) {
                        //     recipeListMain.clear();
                        //     pageCount = 0;
                        //     getData();
                        //   } else if (_tabController!.index == 1) {
                        //     eventListMain.clear();
                        //     EventPageCount = 0;
                        //     getEventData();
                        //   }
                        //   else{
                        //     treatListMain.clear();
                        //     treatPageCount = 0;
                        //     getTreatData();
                        //   }
                        // }),
                        labelStyle: TextStyle(
                            fontSize: size.width * 0.04,
                            fontFamily: AppFont.latoRegular,
                            fontWeight: FontWeight.bold),
                        indicatorColor: Colors.transparent,
                        labelColor: Colors.black,
                        indicatorSize: TabBarIndicatorSize.label,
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
                                  "${totalRecipe ?? "0"} ${totalRecipe == 0 || totalRecipe == 1 ? "Recipe" : "Recipes"}",
                                  style: _tabController!.index == 0
                                      ? ProfileConstraint
                                          .profileRecEventZeroTextStyle(size)
                                      : ProfileConstraint
                                          .profileRecEventOneTextStyle(size)),
                            ],
                          ),

                          // ///Event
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
                          //       "${totalEvent ?? "0"} ${totalEvent == 0 || totalEvent == 1 ? "Event" : "Events"}",
                          //       style: _tabController!.index == 1
                          //           ? ProfileConstraint
                          //               .profileRecEventZeroTextStyle(size)
                          //           : ProfileConstraint
                          //               .profileRecEventOneTextStyle(size),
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
                          //       "${totalTreat ?? "0"} ${"Treats"}",
                          //       style: _tabController!.index == 2
                          //           ? ProfileConstraint
                          //               .profileRecEventZeroTextStyle(size)
                          //           : ProfileConstraint
                          //               .profileRecEventOneTextStyle(size),
                          //     )
                          //   ],
                          // )
                        ],
                      ),
                      Flexible(
                        child: SizedBox(
                          height: size.height,
                          child: TabBarView(
                            physics: const BouncingScrollPhysics(),
                            controller: _tabController,
                            children: [
                              ///TabBar one

                              _recipeWidget(size),

                              // /// TabBar Two
                              // SingleChildScrollView(
                              //   child: Column(
                              //     mainAxisAlignment: MainAxisAlignment.center,
                              //     children: [
                              //       Container(
                              //         color: AppColors.lightRed,
                              //         height: size.height * 0.07,
                              //         child: Row(
                              //           mainAxisAlignment:
                              //               MainAxisAlignment.spaceEvenly,
                              //           children: [
                              //             /// Host
                              //             SizedBox(
                              //               width: size.width * 0.3,
                              //               child: BuildElevatedRounded(
                              //                   text: StringConstraint.host,
                              //                   onTap: () {
                              //                     setState(() {
                              //                       host = true;
                              //                       eventPageCount = 0;
                              //                       totalEvent = 0;
                              //                       eventListMain.clear();
                              //                       getEventData();
                              //                     });
                              //                   },
                              //                   background: host == true
                              //                       ? AppColors.appRedColor
                              //                       : Colors.white,
                              //                   textColor: host == true
                              //                       ? Colors.white
                              //                       : Colors.black,
                              //                   whichData:
                              //                       StringConstraint.recipes),
                              //             ),
                              //
                              //             /// Interested
                              //             SizedBox(
                              //               width: size.width * 0.35,
                              //               child: BuildElevatedRounded(
                              //                   text: StringConstraint
                              //                       .interested,
                              //                   onTap: () {
                              //                     setState(() {
                              //                       host = false;
                              //                       eventPageCount = 0;
                              //                       totalEvent = 0;
                              //                       eventListMain.clear();
                              //                       getEventData();
                              //                     });
                              //                   },
                              //                   background: host == false
                              //                       ? AppColors.appRedColor
                              //                       : Colors.white,
                              //                   textColor: host == false
                              //                       ? Colors.white
                              //                       : Colors.black,
                              //                   whichData:
                              //                       StringConstraint.recipes),
                              //             ),
                              //           ],
                              //         ),
                              //       ),
                              //
                              //       /// All Build List
                              //       host == true
                              //           ? _eventWidget(size)
                              //           : _eventWidget(size),
                              //     ],
                              //   ),
                              // ),
                              //
                              // ///Treat
                              // _treatWidget(size),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          );
  }

  accountState(Size size) {
    return Container(
      color: AppColors.lightGrey,
      child: profileData.id == null
          ? Container(
              height: size.height * 0.015,
            )
          : Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: Padding(
                      padding: EdgeInsets.only(left: size.width * 0.03),
                      child: Container(
                        height: size.height * 0.055,
                        decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(20.0),
                            color: Colors.white),
                        child: TextFormField(
                            key: accountIntro.searchKey,
                            style: ProfileConstraint.searchTextStyle(size),
                            controller: searchController,
                            focusNode: myFocusNode,
                            cursorColor: Colors.grey,
                            textAlign: TextAlign.left,
                            inputFormatters: [
                              NoLeadingSpaceFormatter(),
                              FilteringTextInputFormatter.deny(REGEX_EMOJI),
                            ],
                            decoration: InputDecoration(
                              prefix: const Text("  "),
                              suffixIcon: const Icon(
                                Icons.search,
                                color: Colors.black,
                              ),
                              hintText: "Search through your profile",
                              hintStyle:
                                  ProfileConstraint.searchHintTextStyle(size),
                              border: InputBorder.none,
                            ),
                            onFieldSubmitted: (value) {
                              if (_tabController!.index == 0) {
                                recipeListMain.clear();
                                pageCount = 0;
                                getData();
                              }
                              // else if (_tabController!.index == 1) {
                              //   eventListMain.clear();
                              //   eventPageCount = 0;
                              //   getEventData();
                              // } else {
                              //   treatListMain.clear();
                              //   treatPageCount = 0;
                              //   getTreatData();
                              // }
                              setState(() {});
                            }),
                      ),
                    )),
                    InkWell(
                      onTap: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        AppUtils.instance.pushScreen(
                            context,
                            DrawerScreen(
                              userImage: profileData.images!.isEmpty
                                  ? ""
                                  : "${StringConstraint.s3ProfileURL}/${profileData.images![0].imagePath}",
                              handleName: profileData.handler == null
                                  ? ""
                                  : "@${profileData.handler}",
                              userName: profileData.name == null
                                  ? ""
                                  : profileData.name.toString(),
                            ));
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                            right: size.width * 0.04,
                            bottom: size.height * 0.02,
                            top: size.height * 0.02,
                            left: size.width * 0.02),
                        child: Icon(
                          key: profileDrawerIntro.drawerKey,
                          Icons.menu,
                          size: size.width * 0.075,
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  decoration: ComponentConstraint.whiteDecoration,
                  child: Column(
                    children: [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: size.height * 0.02),
                        child: SizedBox(
                          width: size.width,
                          //   color: Colors.yellow,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.03),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    width: size.width,
                                    // height: size.height * 0.115,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                              child: ProfileConstraint()
                                                  .profileNameWidget(
                                                      size: size,
                                                      text: profileData.name),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(),
                                        profileData.handler == null
                                            ? const SizedBox()
                                            : ProfileConstraint()
                                                .profileHandlerWidget(
                                                    size: size,
                                                    text: profileData.handler),
                                        ProfileConstraint().profileAboutWidget(
                                            size: size,
                                            text: profileData.about),
                                        OpenContainerWrapper(
                                          path: "UserProfile",
                                          pointValue:
                                              Provider.of<GetBalanceController>(
                                                      context,
                                                      listen: true)
                                                  .balanceValue
                                                  .toString(),
                                          rootValue: "Account",
                                          transitionType: _transitionType,
                                          closedBuilder: (BuildContext _,
                                              VoidCallback openContainer) {
                                            return InkWellOverlay(
                                                openContainer: openContainer,
                                                child: ProfileConstraint()
                                                    .knowMoreWidget(size));
                                          },
                                          subscribeCount:
                                              profileData.follower!.length,
                                          followCount:
                                              profileData.following!.length,
                                          meData: profileData,
                                          whereCome: "Me",
                                          onClosed: _showMarkedAsDoneSnackBar,
                                        ),
                                        ProfileConstraint()
                                            .profilePointShowWidget(
                                          onTap: () {
                                            AppUtils.instance.pushScreen(
                                                context,
                                                const TransactionReferral());
                                          },
                                          key: accountIntro.pointsKey,
                                          size: size,
                                          text:
                                              "${Provider.of<GetBalanceController>(context, listen: true).balanceValue.toString() == "0" ? "0" : Provider.of<GetBalanceController>(context, listen: true).balanceValue.toString()} "
                                              "${Provider.of<GetBalanceController>(context, listen: true).balanceValue.toString() == "0" || Provider.of<GetBalanceController>(context, listen: true).balanceValue.toString() == "1" ? "Point" : "Points"}",
                                          //  Provider.of<GetBalanceController>(context, listen: true).balanceValue.toString(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // SizedBox(width: size.width * 0.04),
                                OpenContainerWrapper(
                                  path: "UserProfile",
                                  pointValue: Provider.of<GetBalanceController>(
                                          context,
                                          listen: true)
                                      .balanceValue
                                      .toString(),
                                  rootValue: "Account",
                                  transitionType: _transitionType,
                                  closedBuilder: (BuildContext _,
                                      VoidCallback openContainer) {
                                    return InkWellOverlay(
                                        openContainer: openContainer,
                                        child: SizedBox(
                                          height: size.height * 0.115,
                                          // width: size.width * 0.25,
                                          child:
                                              ProfileConstraint().imageWidget(
                                            size: size,
                                            image: profileData.images!.isEmpty
                                                ? ""
                                                : "${StringConstraint.s3ProfileURL}/${profileData.images![0].imagePath.toString()}",
                                          ),
                                        ));
                                  },
                                  subscribeCount: profileData.follower!.length,
                                  followCount: profileData.following!.length,
                                  meData: profileData,
                                  whereCome: "Me",
                                  onClosed: _showMarkedAsDoneSnackBar,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: size.height * 0.01),
                        child: Container(
                          height: size.height * 0.06,
                          width: size.width,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  if (profileData.follower!.isEmpty) {
                                    StringConstraint.notFollowingYet
                                        .showToast(context);
                                  } else {
                                    AppUtils.instance.pushScreen(
                                        context,
                                        SubScribeScreen(
                                          id: getUserId(),
                                        ));
                                  }
                                },
                                child: Text(
                                  '${profileData.follower!.length} ${profileData.follower!.length <= 1 ? StringConstraint.subscriber : StringConstraint.subscribers}',
                                  style: ProfileConstraint
                                      .profileSubsFollowTextStyle(size),
                                ),
                              ),
                              SizedBox(
                                height: size.height * 0.07,
                                child: const VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  if (profileData.following!.isEmpty) {
                                    StringConstraint.notFollowingYet
                                        .showToast(context);
                                  } else {
                                    AppUtils.instance.pushScreen(
                                        context,
                                        FollowingScreen(
                                          id: getUserId(),
                                        ));
                                  }
                                },
                                child: Text(
                                    '${profileData.following!.length} Following',
                                    style: ProfileConstraint
                                        .profileSubsFollowTextStyle(size)),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  /// Recipe Widget
  recipeWidget(Size size) {
    return recipeListMain.isEmpty
        ? SingleChildScrollView(
            child: SizedBox(
              height: size.height * 0.4,
              child:
                  const NoDataFoundColumn(text: StringConstraint.noDataFound),
            ),
          )
        : Container(
            color: Colors.white,
            height: size.height * 0.6,
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.02, horizontal: size.height * 0.01),
            child: GridView.builder(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              itemCount: recipeListMain.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: MediaQuery.of(context).size.width /
                      (MediaQuery.of(context).size.height / 2.2),
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0),
              itemBuilder: (BuildContext context, int index) {
                return OpenContainerWrapper(
                  path: "Recipe",
                  transitionType: _transitionType,
                  closedBuilder: (BuildContext _, VoidCallback openContainer) {
                    return AccountViewRecipeWidget(
                      openContainer: openContainer,
                      recipeList: recipeListMain[index],
                      onTap: () {
                        deleteRecipe(id: recipeListMain[index].id!.toInt());
                      },
                      whichPlace: "Me",
                    );
                  },
                  onClosed: _showMarkedAsDoneSnackBar,
                  type: recipeListMain[index].recipeType.toString(),
                  recipeName: recipeListMain[index].name.toString(),
                  recipeId: recipeListMain[index].id.toString(),
                );
              },
            ));
  }

  /// Treat Widget
  treatWidget(Size size) {
    return treatListMain.isEmpty
        ? SingleChildScrollView(
            child: SizedBox(
              height: size.height * 0.4,
              child:
                  const NoDataFoundColumn(text: StringConstraint.noDataFound),
            ),
          )
        : Container(
            color: Colors.white,
            height: size.height * 0.6,
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.02, horizontal: size.height * 0.01),
            child: GridView.builder(
              controller: _treatScrollController,
              physics: const BouncingScrollPhysics(),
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
                  closedBuilder: (BuildContext _, VoidCallback openContainer) {
                    return AccountTreatViewWidget(
                      openContainer: openContainer,
                      index: index,
                      size: size,
                      treatList: treatListMain[index],
                    );
                  },
                  onClosed: _showMarkedAsDoneSnackBar,
                  treatId: treatListMain[index].id.toString(),
                  treatName: treatListMain[index].title.toString(),
                );
              },
            ));
  }

  /// Event ListWidget
  eventWidget(Size size) {
    return eventListMain.isEmpty
        ? const NoDataFoundColumn(text: StringConstraint.noDataFound)
        : ListView.separated(
            controller: _scrollControllerEvent,
            itemCount: eventListMain.length,
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return OpenContainerWrapper(
                path: "Event",
                transitionType: _transitionType,
                closedBuilder: (BuildContext _, VoidCallback openContainer) {
                  return UpcomingEventsView(
                    size: MediaQuery.of(context).size,
                    eventDataList: eventListMain[index],
                    showUpcoming: false,
                  );
                },
                onClosed: _showMarkedAsDoneSnackBar,
                // type: eventListMain[index].recipeType.toString(),
                recipeName: eventListMain[index].name.toString(),
                recipeId: eventListMain[index].id.toString(),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(
                height: size.height * 0.01,
              );
            },
          );
  }

  deleteRecipe({required int id}) {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.028, vertical: size.height * 0.35),
            child: Container(
              height: size.height * 0.19,
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.035,
                    vertical: size.height * 0.017),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          StringConstraint.deleteRecipe,
                          style: TextStyle(
                              fontSize: size.width * 0.05,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.loraRegular,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.appRedColor),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    Text(
                      StringConstraint.confirmDeleteRecipeContent,
                      style: TextStyle(
                        fontSize: size.width * 0.04,
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    SizedBox(
                      height: size.height * 0.05,
                      width: size.width * 0.65,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              AppUtils.instance.popScreen(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  border:
                                      Border.all(color: AppColors.appRedColor),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
                              height: size.height * 0.05,
                              width: size.width * 0.3,
                              child: Center(
                                child: Text(
                                  StringConstraint.cancel,
                                  style: TextStyle(
                                      color: AppColors.appRedColor,
                                      fontSize: size.width * 0.04),
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              deleteRecipeBloc.recipeRemoveBookMarkDs(
                                  url: id.toString());
                              listenForDelete(id);
                              Navigator.pop(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: AppColors.appRedColor,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
                              height: size.height * 0.05,
                              width: size.width * 0.3,
                              child: Center(
                                child: Text(
                                  StringConstraint.submitC,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: size.width * 0.04),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
