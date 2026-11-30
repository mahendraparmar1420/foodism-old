/// File Name : edit_profile.dart
/// Created by: Aatman Shah
/// Created Date : 26-AUGUST-2022
/// Purpose : for user's favourite page
import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/no_data_found.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/show_host_event_bottom_sheet.dart';
import '../Home_screen/Events/model/bloc/bookmark_remove_event_bloc.dart';
import '../Home_screen/Events/model/entity/bookmark_add_event_request.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Helper/open_container.dart';
import '../Home_screen/Recipes/model/bloc/recipe_bookmark_bloc.dart';
import '../Home_screen/Recipes/model/bloc/recipe_removebookmark_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_bookmark.dart';
import '../Home_screen/Recipes/model/state/recipe_bookmark_state.dart';
import '../Home_screen/Treats/model/bloc/treat_remove_bookmark_bloc.dart';
import '../Login/login_screen.dart';

class MyFavourites extends StatefulWidget {
  const MyFavourites({Key? key}) : super(key: key);

  @override
  State<MyFavourites> createState() => _MyFavouritesState();
}

class _MyFavouritesState extends State<MyFavourites>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  bool eventSelected = false;

  final RecipeBookMarkResponse recipeBookMarkResponse =
      RecipeBookMarkResponse();
  final RecipeBookMarkBloc recipeBookMarkBloc = RecipeBookMarkBloc();
  RecipeRemoveBookMarkBloc recipeRemoveBookMarkBloc =
      RecipeRemoveBookMarkBloc();
  BookmarkRemoveEventRequest bookmarkRemoveEventRequest =
      BookmarkRemoveEventRequest();
  BookmarkRemoveEventBloc bookmarkRemoveEventBloc = BookmarkRemoveEventBloc();
  TreatBookMarkRemoveBloc treatBookMarkRemoveBloc = TreatBookMarkRemoveBloc();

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
    // TODO: implement initState
    super.initState();
    _tabController = TabController(
        vsync: this,
        length: 1,
        // initialIndex: widget.imageOrVideo == "image"? 0 : 1
        initialIndex: 0);
    recipeBookMarkBloc.recipeBookMarkDS();
    bookMarkListener();
  }

  removeFavouriteListener(int id) {
    recipeRemoveBookMarkBloc.bookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0;
              i < StringListConstraint.recipeBookMarkList.length;
              i++) {
            if (StringListConstraint.recipeBookMarkList[i].id == id) {
              StringListConstraint.recipeBookMarkList.removeAt(i);
            }
            if (mounted) {
              setState(() {});
            }
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            setState(() {
              StringListConstraint.clearData();
              AppUtils.instance
                  .pushScreen(context, LoginScreen(), isRemoveUntil: true);
              StringListConstraint.clearData();
            });
          } else {
            print(value);
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Event remove from favourites
  removeEventFavouriteListener(int id) {
    bookmarkRemoveEventBloc.bookmarkRemoveEventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0;
              i < StringListConstraint.eventBookMarkList.length;
              i++) {
            if (StringListConstraint.eventBookMarkList[i].id == id) {
              StringListConstraint.eventBookMarkList.removeAt(i);
            }
            if (mounted) {
              setState(() {});
            }
          }
        } else if (value.data!.fail == false) {
          print("fail");
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            setState(() {
              StringListConstraint.clearData();
              AppUtils.instance
                  .pushScreen(context, LoginScreen(), isRemoveUntil: true);
              StringListConstraint.clearData();
            });
          } else {
            print(value);
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Get BookMarks Listner
  bookMarkListener() {
    recipeBookMarkBloc.bookmarkState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.recipeBookMarkList = [];
        StringListConstraint.eventBookMarkList = [];
        StringListConstraint.treatBookMarkList = [];

        if (value.data!.success == true) {
          StringListConstraint.recipeBookMarkList = value.data!.data!.recipes!;
          StringListConstraint.eventBookMarkList = value.data!.data!.events!;
          StringListConstraint.treatBookMarkList = value.data!.data!.treats!;
          if (mounted) {
            setState(() {});
          }
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  removeTreatFavouriteListener(int id) {
    treatBookMarkRemoveBloc.treatBookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0;
              i < StringListConstraint.treatBookMarkList.length;
              i++) {
            if (StringListConstraint.treatBookMarkList[i].id.toString() ==
                id.toString()) {
              StringListConstraint.treatBookMarkList.removeAt(i);
            }
            if (mounted) {
              setState(() {});
            }
          }
        } else if (value.data!.fail == false) {
          print("fail");
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            setState(() {
              StringListConstraint.clearData();
              AppUtils.instance
                  .pushScreen(context, LoginScreen(), isRemoveUntil: true);
              StringListConstraint.clearData();
            });
          } else {
            print(value);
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
    return Scaffold(
      extendBody: true,
      appBar: buildAppBar(
          name: StringConstraint.myFavourites,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      // appBar: AppBarShow.appBarShow(color: Colors.white),
      backgroundColor: AppColors.scaffoldBackGroundColor,
      body: _showFavourites(size),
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

  Widget _showFavourites(Size size) => StreamBuilder<RecipeBookMarkState>(
      stream: recipeBookMarkBloc.bookmarkState,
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
          return showFavourites(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return showFavourites(size);
        }
        return showFavourites(size);
      });

  Widget showFavourites(Size size) {
    return Container(
        height: size.height,
        width: size.width,
        decoration: ComponentConstraint.whiteDecoration,
        child: Padding(
          padding: EdgeInsets.only(
              left: size.width * 0.02,
              right: size.width * 0.02,
              top: size.height * 0.01,
              bottom: size.height * 0.035),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                child: TabBar(
                  indicatorColor: AppColors.appRedColor,
                  labelColor: Colors.black,
                  // isScrollable: true,
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorWeight: 0.01,
                  controller: _tabController!
                    ..addListener(() {
                      setState(() {});
                    }),
                  tabs: [
                    Container(
                      child: Text(
                        StringConstraint.recipes,
                        style: TextStyle(
                            fontSize: size.width * 0.05,
                            color: _tabController!.index == 0
                                ? Colors.black
                                : Colors.black38,
                            fontWeight: _tabController!.index == 0
                                ? FontWeight.w600
                                : FontWeight.w500,
                            fontFamily: AppFont.latoRegular,
                            decoration: _tabController!.index == 0
                                ? TextDecoration.underline
                                : TextDecoration.none,
                            decorationThickness: 2,
                            decorationColor: AppColors.primaryColor),
                      ),
                    ),
                    // Container(
                    //   child: Text(
                    //     StringConstraint.events,
                    //     style: TextStyle(
                    //         fontSize: size.width * 0.05,
                    //         color: _tabController!.index == 1
                    //             ? Colors.black
                    //             : Colors.black38,
                    //         fontWeight: _tabController!.index == 1
                    //             ? FontWeight.w600
                    //             : FontWeight.w500,
                    //         fontFamily: AppFont.latoRegular,
                    //         decoration: _tabController!.index == 1
                    //             ? TextDecoration.underline
                    //             : TextDecoration.none,
                    //         decorationThickness: 2,
                    //         decorationColor: AppColors.primaryColor),
                    //   ),
                    // ),
                    // Container(
                    //   child: Text(
                    //     StringConstraint.treats,
                    //     style: TextStyle(
                    //         fontSize: size.width * 0.05,
                    //         color: _tabController!.index == 2
                    //             ? Colors.black
                    //             : Colors.black38,
                    //         fontWeight: _tabController!.index == 2
                    //             ? FontWeight.w600
                    //             : FontWeight.w500,
                    //         fontFamily: AppFont.latoRegular,
                    //         decoration: _tabController!.index == 2
                    //             ? TextDecoration.underline
                    //             : TextDecoration.none,
                    //         decorationThickness: 2,
                    //         decorationColor: AppColors.primaryColor),
                    //   ),
                    // ),
                  ],
                ),
              ),
              Flexible(
                child: TabBarView(controller: _tabController, children: [
                  StringListConstraint.recipeBookMarkList.isEmpty
                      ? NoDataFoundColumn(text: StringConstraint.noDataFound)
                      : Container(
                          color: Colors.white,
                          height: size.height * 0.6,
                          padding: EdgeInsets.only(
                            top: size.height * 0.02,
                          ),
                          child: GridView.builder(
                            physics: BouncingScrollPhysics(),
                            itemCount:
                                StringListConstraint.recipeBookMarkList.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: MediaQuery.of(context)
                                            .size
                                            .width /
                                        (MediaQuery.of(context).size.height /
                                            2.2),
                                    crossAxisSpacing: size.width * 0.02,
                                    mainAxisSpacing: size.height * 0.01),
                            itemBuilder: (BuildContext context, int index) {
                              return OpenContainerWrapper(
                                  path: "Recipe",
                                  transitionType: _transitionType,
                                  closedBuilder: (BuildContext _,
                                      VoidCallback openContainer) {
                                    return InkWellOverlay(
                                        openContainer: openContainer,
                                        child: Stack(children: [
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Colors.grey.shade300,
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10))),
                                          ),
                                          Stack(children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                    height: size.height * 0.15,
                                                    width: size.width,
                                                    child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.all(
                                                                Radius.circular(
                                                                    10)),
                                                        child: ViewImage(
                                                          url: StringListConstraint
                                                              .recipeBookMarkList[
                                                                  index]
                                                              .image
                                                              .toString(),
                                                        ))),
                                                Flexible(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Text(
                                                      StringListConstraint
                                                          .recipeBookMarkList[
                                                              index]
                                                          .name!
                                                          .toCapitalized(),
                                                      maxLines: 1,
                                                      style: TextStyle(
                                                          fontFamily: AppFont
                                                              .cooperMdBT,
                                                          fontSize: size.width *
                                                              0.04),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            Stack(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  10)),
                                                      gradient: LinearGradient(
                                                        stops: [0.3, 0.9],
                                                        begin:
                                                            Alignment.topCenter,
                                                        end: Alignment
                                                            .bottomCenter,
                                                        colors: [
                                                          Colors.transparent,
                                                          Colors.black26
                                                        ],
                                                      )),
                                                  height: size.height * 0.15,
                                                  width: size.width,
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal:
                                                                size.width *
                                                                    0.008,
                                                            vertical:
                                                                size.height *
                                                                    0.007),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            recipeRemoveBookMarkBloc
                                                                .recipeRemoveBookMarkDs(
                                                                    url:
                                                                        "${StringListConstraint.recipeBookMarkList[index].id}/remove-bookmark");
                                                            removeFavouriteListener(
                                                                StringListConstraint
                                                                    .recipeBookMarkList[
                                                                        index]
                                                                    .id!
                                                                    .toInt());
                                                          },
                                                          child: Icon(
                                                            Icons.delete,
                                                            color: Colors.white,
                                                            size: size.width *
                                                                0.05,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                StringListConstraint
                                                            .recipeBookMarkList[
                                                                index]
                                                            .recipeType !=
                                                        "Written"
                                                    ? IgnorePointer(
                                                        child: Container(
                                                            decoration:
                                                                const BoxDecoration(
                                                              borderRadius: BorderRadius
                                                                  .all(Radius
                                                                      .circular(
                                                                          10)),
                                                            ),
                                                            height:
                                                                size.height *
                                                                    0.15,
                                                            width: size.width,
                                                            child: Center(
                                                              child: Container(

                                                                  // decoration: BoxDecoration(
                                                                  //     color: Colors.white60,
                                                                  //     borderRadius: BorderRadius.circular(5)
                                                                  // ),
                                                                  child: Padding(
                                                                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.001),
                                                                      child: Icon(
                                                                        Icons
                                                                            .play_circle_outlined,
                                                                        size: size.width *
                                                                            0.11,
                                                                        color: Colors
                                                                            .white,
                                                                      ))),
                                                            )),
                                                      )
                                                    : Container(),
                                              ],
                                            )
                                          ])
                                        ]));
                                  },
                                  onClosed: _showMarkedAsDoneSnackbar,
                                  type: StringListConstraint
                                      .recipeBookMarkList[index].recipeType
                                      .toString(),
                                  recipeId: StringListConstraint
                                      .recipeBookMarkList[index].id
                                      .toString(),
                                  recipeName: StringListConstraint
                                      .recipeBookMarkList[index].name
                                      .toString());
                            },
                          )),

                  // ///Events
                  // StringListConstraint.eventBookMarkList.isEmpty
                  //     ? NoDataFoundColumn(text: StringConstraint.noDataFound)
                  //     : Container(
                  //   // height: size.height * 0.17,
                  //   child: Container(
                  //       color: Colors.white,
                  //       height: size.height * 0.6,
                  //       padding: EdgeInsets.symmetric(
                  //         vertical: size.height * 0.02,
                  //       ),
                  //       child: GridView.builder(
                  //         physics: BouncingScrollPhysics(),
                  //         itemCount: StringListConstraint
                  //             .eventBookMarkList.length,
                  //         gridDelegate:
                  //         SliverGridDelegateWithFixedCrossAxisCount(
                  //             crossAxisCount: 2,
                  //             childAspectRatio: MediaQuery.of(context)
                  //                 .size
                  //                 .width /
                  //                 (MediaQuery.of(context)
                  //                     .size
                  //                     .height /
                  //                     2.2),
                  //             crossAxisSpacing: size.width * 0.02,
                  //             mainAxisSpacing: size.height * 0.01),
                  //         itemBuilder: (BuildContext context, int index) {
                  //           return OpenContainerWrapper(
                  //             path: "Events",
                  //             transitionType: _transitionType,
                  //             closedBuilder: (BuildContext _,
                  //                 VoidCallback openContainer) {
                  //               return InkWellOverlay(
                  //                   openContainer: openContainer,
                  //                   child: Stack(children: [
                  //                     Container(
                  //                       decoration: BoxDecoration(
                  //                           color: Colors.grey.shade300,
                  //                           borderRadius:
                  //                           BorderRadius.all(
                  //                               Radius.circular(10))),
                  //                     ),
                  //                     Stack(children: [
                  //                       Column(
                  //                         crossAxisAlignment:
                  //                         CrossAxisAlignment.start,
                  //                         children: [
                  //                           Container(
                  //                               height:
                  //                               size.height * 0.15,
                  //                               width: size.width,
                  //                               child: ClipRRect(
                  //                                 borderRadius:
                  //                                 BorderRadius.all(
                  //                                     Radius.circular(
                  //                                         10)),
                  //                                 child: Image.network(
                  //                                     "${StringListConstraint.eventBookMarkList[index].image}",
                  //                                     fit: BoxFit.cover,
                  //                                     errorBuilder:
                  //                                         (context, url,
                  //                                         error) =>
                  //                                         Image.asset(
                  //                                           ImageConstraint
                  //                                               .defaultGlobal,
                  //                                           fit: BoxFit
                  //                                               .cover,
                  //                                         )),
                  //                               )),
                  //                           Flexible(
                  //                             child: Padding(
                  //                               padding:
                  //                               EdgeInsets.all(8.0),
                  //                               child: Text(
                  //                                 StringListConstraint
                  //                                     .eventBookMarkList[
                  //                                 index]
                  //                                     .name
                  //                                     .toString()
                  //                                     .toCapitalized(),
                  //                                 maxLines: 1,
                  //                                 style: TextStyle(
                  //                                     fontFamily: AppFont
                  //                                         .cooperMdBT,
                  //                                     fontSize:
                  //                                     size.width *
                  //                                         0.04),
                  //                               ),
                  //                             ),
                  //                           )
                  //                         ],
                  //                       ),
                  //                       Container(
                  //                         decoration: BoxDecoration(
                  //                             borderRadius:
                  //                             BorderRadius.all(
                  //                                 Radius.circular(
                  //                                     10)),
                  //                             gradient: LinearGradient(
                  //                               stops: [0.3, 0.7],
                  //                               begin:
                  //                               Alignment.topCenter,
                  //                               end: Alignment
                  //                                   .bottomCenter,
                  //                               colors: [
                  //                                 Colors.transparent,
                  //                                 Colors.black26
                  //                               ],
                  //                             )),
                  //                         height: size.height * 0.15,
                  //                         width: size.width,
                  //                         child: Padding(
                  //                           padding: EdgeInsets.symmetric(
                  //                               horizontal:
                  //                               size.width * 0.008,
                  //                               vertical:
                  //                               size.height * 0.007),
                  //                           child: Row(
                  //                             mainAxisAlignment:
                  //                             MainAxisAlignment.end,
                  //                             crossAxisAlignment:
                  //                             CrossAxisAlignment.end,
                  //                             children: [
                  //                               InkWell(
                  //                                 onTap: () {
                  //                                   bookmarkRemoveEventRequest
                  //                                       .eventId =
                  //                                       StringListConstraint
                  //                                           .eventBookMarkList[
                  //                                       index]
                  //                                           .id
                  //                                           .toString();
                  //                                   bookmarkRemoveEventBloc
                  //                                       .bookmarkRemoveEventDs(
                  //                                       bookmarkRemoveEventRequest:
                  //                                       bookmarkRemoveEventRequest);
                  //
                  //                                   removeEventFavouriteListener(
                  //                                       StringListConstraint
                  //                                           .eventBookMarkList[
                  //                                       index]
                  //                                           .id!
                  //                                           .toInt());
                  //                                 },
                  //                                 child: Icon(
                  //                                   Icons.delete,
                  //                                   color: Colors.white,
                  //                                   size:
                  //                                   size.width * 0.05,
                  //                                 ),
                  //                               ),
                  //                             ],
                  //                           ),
                  //                         ),
                  //                       )
                  //                     ])
                  //                   ]));
                  //             },
                  //             onClosed: _showMarkedAsDoneSnackbar,
                  //             // type: eventListMain[index].recipeType.toString(),
                  //             eventTitle: StringListConstraint
                  //                 .eventBookMarkList[index].name
                  //                 .toString(),
                  //             slug: StringListConstraint
                  //                 .eventBookMarkList[index].slug
                  //                 .toString(),
                  //           );
                  //
                  //           // InkWell(
                  //           //   onTap: () {
                  //           //     AppUtils.instance.pushScreen(
                  //           //         context,
                  //           //         EventViewScreen(
                  //           //           slug: StringListConstraint
                  //           //               .eventBookMarkList[index]
                  //           //               .slug
                  //           //               .toString(),
                  //           //           title: StringListConstraint
                  //           //               .eventBookMarkList[index]
                  //           //               .name
                  //           //               .toString(),
                  //           //         ));
                  //           //   },
                  //           //   child: Stack(children: [
                  //           //     Container(
                  //           //       decoration: BoxDecoration(
                  //           //           color: Colors.grey.shade300,
                  //           //           borderRadius: BorderRadius.all(
                  //           //               Radius.circular(10))),
                  //           //     ),
                  //           //     Stack(children: [
                  //           //       Column(
                  //           //         crossAxisAlignment:
                  //           //         CrossAxisAlignment.start,
                  //           //         children: [
                  //           //           Container(
                  //           //               height: size.height * 0.15,
                  //           //               width: size.width,
                  //           //               child: ClipRRect(
                  //           //                 borderRadius:
                  //           //                 BorderRadius.all(
                  //           //                     Radius.circular(
                  //           //                         10)),
                  //           //                 child: Image.network(
                  //           //                     "${StringListConstraint.eventBookMarkList[index].image}",
                  //           //                     fit: BoxFit.cover,
                  //           //                     errorBuilder:
                  //           //                         (context, url,
                  //           //                         error) =>
                  //           //                         Image.asset(
                  //           //                           ImageConstraint
                  //           //                               .defaultImage,
                  //           //                           fit: BoxFit
                  //           //                               .cover,
                  //           //                         )),
                  //           //               )),
                  //           //           Flexible(
                  //           //             child: Padding(
                  //           //               padding:
                  //           //               EdgeInsets.all(8.0),
                  //           //               child: Text(
                  //           //                 StringListConstraint
                  //           //                     .eventBookMarkList[
                  //           //                 index]
                  //           //                     .name
                  //           //                     .toString()
                  //           //                     .toCapitalized(),
                  //           //                 maxLines: 1,
                  //           //                 style: TextStyle(
                  //           //                     fontFamily: AppFont
                  //           //                         .cooperMdBT,
                  //           //                     fontSize: size.width *
                  //           //                         0.04),
                  //           //               ),
                  //           //             ),
                  //           //           )
                  //           //         ],
                  //           //       ),
                  //           //       Container(
                  //           //         decoration: BoxDecoration(
                  //           //             borderRadius:
                  //           //             BorderRadius.all(
                  //           //                 Radius.circular(10)),
                  //           //             gradient: LinearGradient(
                  //           //               stops: [0.3, 0.7],
                  //           //               begin: Alignment.topCenter,
                  //           //               end: Alignment.bottomCenter,
                  //           //               colors: [
                  //           //                 Colors.transparent,
                  //           //                 Colors.black26
                  //           //               ],
                  //           //             )),
                  //           //         height: size.height * 0.15,
                  //           //         width: size.width,
                  //           //         child: Padding(
                  //           //           padding: EdgeInsets.symmetric(
                  //           //               horizontal:
                  //           //               size.width * 0.008,
                  //           //               vertical:
                  //           //               size.height * 0.007),
                  //           //           child: Row(
                  //           //             mainAxisAlignment:
                  //           //             MainAxisAlignment.end,
                  //           //             crossAxisAlignment:
                  //           //             CrossAxisAlignment.end,
                  //           //             children: [
                  //           //               InkWell(
                  //           //                 onTap: () {
                  //           //                   bookmarkRemoveEventRequest
                  //           //                       .eventId =
                  //           //                       StringListConstraint
                  //           //                           .eventBookMarkList[
                  //           //                       index]
                  //           //                           .id
                  //           //                           .toString();
                  //           //                   bookmarkRemoveEventBloc
                  //           //                       .bookmarkRemoveEventDs(
                  //           //                       bookmarkRemoveEventRequest:
                  //           //                       bookmarkRemoveEventRequest);
                  //           //
                  //           //                   removeEventFavouriteListener(
                  //           //                       StringListConstraint
                  //           //                           .eventBookMarkList[
                  //           //                       index]
                  //           //                           .id!
                  //           //                           .toInt());
                  //           //                 },
                  //           //                 child: Icon(
                  //           //                   Icons.delete,
                  //           //                   color: Colors.white,
                  //           //                   size: size.width * 0.05,
                  //           //                 ),
                  //           //               ),
                  //           //             ],
                  //           //           ),
                  //           //         ),
                  //           //       )
                  //           //     ])
                  //           //   ]));
                  //         },
                  //       )),
                  // ),
                  //
                  // ///Treat
                  // StringListConstraint.treatBookMarkList.isEmpty
                  //     ? NoDataFoundColumn(text: StringConstraint.noDataFound)
                  //     : Container(
                  //   // height: size.height * 0.17,
                  //   child: Container(
                  //       color: Colors.white,
                  //       height: size.height * 0.6,
                  //       padding: EdgeInsets.symmetric(
                  //         vertical: size.height * 0.02,
                  //       ),
                  //       child: GridView.builder(
                  //         physics: BouncingScrollPhysics(),
                  //         itemCount: StringListConstraint
                  //             .treatBookMarkList.length,
                  //         gridDelegate:
                  //         SliverGridDelegateWithFixedCrossAxisCount(
                  //             crossAxisCount: 2,
                  //             childAspectRatio: MediaQuery.of(context)
                  //                 .size
                  //                 .width /
                  //                 (MediaQuery.of(context)
                  //                     .size
                  //                     .height /
                  //                     2.2),
                  //             crossAxisSpacing: size.width * 0.02,
                  //             mainAxisSpacing: size.height * 0.01),
                  //         itemBuilder: (BuildContext context, int index) {
                  //           return OpenContainerWrapper(
                  //             path: "Treats",
                  //             transitionType: _transitionType,
                  //             closedBuilder: (BuildContext _,
                  //                 VoidCallback openContainer) {
                  //               return InkWellOverlay(
                  //                   openContainer: openContainer,
                  //                   child: Stack(children: [
                  //                     Container(
                  //                       decoration: BoxDecoration(
                  //                           color: Colors.grey.shade300,
                  //                           borderRadius:
                  //                           BorderRadius.all(
                  //                               Radius.circular(10))),
                  //                     ),
                  //                     Stack(children: [
                  //                       Column(
                  //                         crossAxisAlignment:
                  //                         CrossAxisAlignment.start,
                  //                         children: [
                  //                           Container(
                  //                               height:
                  //                               size.height * 0.15,
                  //                               width: size.width,
                  //                               child: ClipRRect(
                  //                                   borderRadius:
                  //                                   BorderRadius.all(
                  //                                       Radius
                  //                                           .circular(
                  //                                           10)),
                  //                                   child: ViewImage(
                  //                                     url: StringListConstraint
                  //                                         .treatBookMarkList[
                  //                                     index]
                  //                                         .image
                  //                                         .toString(),
                  //                                   ))),
                  //                           Flexible(
                  //                             child: Padding(
                  //                               padding:
                  //                               EdgeInsets.all(8.0),
                  //                               child: Text(
                  //                                 StringListConstraint
                  //                                     .treatBookMarkList[
                  //                                 index]
                  //                                     .name
                  //                                     .toString()
                  //                                     .toCapitalized(),
                  //                                 maxLines: 1,
                  //                                 style: TextStyle(
                  //                                     fontFamily: AppFont
                  //                                         .cooperMdBT,
                  //                                     fontSize:
                  //                                     size.width *
                  //                                         0.04),
                  //                               ),
                  //                             ),
                  //                           )
                  //                         ],
                  //                       ),
                  //                       Container(
                  //                         decoration: BoxDecoration(
                  //                             borderRadius:
                  //                             BorderRadius.all(
                  //                                 Radius.circular(
                  //                                     10)),
                  //                             gradient: LinearGradient(
                  //                               stops: [0.3, 0.7],
                  //                               begin:
                  //                               Alignment.topCenter,
                  //                               end: Alignment
                  //                                   .bottomCenter,
                  //                               colors: [
                  //                                 Colors.transparent,
                  //                                 Colors.black26
                  //                               ],
                  //                             )),
                  //                         height: size.height * 0.15,
                  //                         width: size.width,
                  //                         child: Padding(
                  //                           padding: EdgeInsets.symmetric(
                  //                               horizontal:
                  //                               size.width * 0.008,
                  //                               vertical:
                  //                               size.height * 0.007),
                  //                           child: Row(
                  //                             mainAxisAlignment:
                  //                             MainAxisAlignment.end,
                  //                             crossAxisAlignment:
                  //                             CrossAxisAlignment.end,
                  //                             children: [
                  //                               InkWell(
                  //                                 onTap: () {
                  //                                   treatBookMarkRemoveBloc
                  //                                       .recipeRemoveBookMarkDs(
                  //                                       url: StringListConstraint
                  //                                           .treatBookMarkList[
                  //                                       index]
                  //                                           .id!
                  //                                           .toString());
                  //                                   removeTreatFavouriteListener(
                  //                                       StringListConstraint
                  //                                           .treatBookMarkList[
                  //                                       index]
                  //                                           .id!
                  //                                           .toInt());
                  //                                 },
                  //                                 child: Icon(
                  //                                   Icons.delete,
                  //                                   color: Colors.white,
                  //                                   size:
                  //                                   size.width * 0.05,
                  //                                 ),
                  //                               ),
                  //                             ],
                  //                           ),
                  //                         ),
                  //                       )
                  //                     ])
                  //                   ]));
                  //             },
                  //             onClosed: _showMarkedAsDoneSnackbar,
                  //             treatName: StringListConstraint
                  //                 .treatBookMarkList[index].name
                  //                 .toString(),
                  //             treatId: StringListConstraint
                  //                 .treatBookMarkList[index].id
                  //                 .toString(),
                  //           );
                  //         },
                  //       )),
                  // ),
                ]),
              )

              // Expanded(
              //   child: Container(
              //     child: Column(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         Image.asset(
              //           ImageConstraint.noEvent,
              //           width: size.width * 0.45,
              //         ),
              //         Text(
              //           StringConstraint. haventAddedEvent,
              //           style: TextStyle(fontSize: size.width * 0.06),
              //         )
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ));
  }
}
