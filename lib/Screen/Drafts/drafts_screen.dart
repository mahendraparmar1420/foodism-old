import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Utils/show_host_event_bottom_sheet.dart';
import 'package:foodism/no_data_found.dart';

import '../../Constraint/component_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Home_screen/Recipes/model/bloc/delete_recipe_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_response.dart';
import '../Home_screen/Recipes/model/state/recipe_list_state.dart';
import '../Update recipe/update_recipe_screen.dart';

class DraftsScreen extends StatefulWidget {
  const DraftsScreen({Key? key}) : super(key: key);

  @override
  State<DraftsScreen> createState() => _DraftsScreenState();
}

class _DraftsScreenState extends State<DraftsScreen>
    with SingleTickerProviderStateMixin {
  int pageCount = 0;
  int totalRecipe = 0;

  TabController? _tabController;
  RecipeListBloc recipeListBloc = RecipeListBloc();
  RecipeListRequest recipeListRequest = RecipeListRequest();
  DeleteRecipeBloc deleteRecipeBloc = DeleteRecipeBloc();

  List<RecipeList> recipeListMain = [];
  ScrollController _scrollController = ScrollController();

  getData() {
    pageCount = pageCount + 1;
    recipeListRequest.limit = "10";
    recipeListRequest.page = pageCount.toString();
    recipeListRequest.userId = getUserId();
    recipeListRequest.status = 0;
    //  recipeListRequest.search = searchController.text;
    recipeListBloc.recipeListDS(recipeListRequest: recipeListRequest);
    recipeListBlocListen();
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
          // totalRecipe = 0;
        }
      }
    });
  }

  /// Delete reciepe
  listenForDelete(int id) {
    deleteRecipeBloc.deleteRecipe.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          if (mounted) {
            for (int i = 0; i < recipeListMain.length; i++) {
              if (recipeListMain[i].id == id) {
                recipeListMain.removeAt(i);
                totalRecipe = totalRecipe - 1;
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

  Widget _RecipeWidget(Size size) => StreamBuilder<RecipeListState>(
      stream: recipeListBloc.recipeState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return recipeListMain.isEmpty
              ? CustomLoader(size: size.width * 0.2)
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(vsync: this, length: 1, initialIndex: 0);
    getData();
    _scrollController.addListener(_scrollListener);
  }

  _scrollListener() {
    if (_scrollController.position.atEdge) {
      if (_scrollController.position.pixels != 0) {
        if (recipeListMain.length < totalRecipe) {
          getData();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      extendBody: true,
      appBar: buildAppBar(
          name: StringConstraint.drafts,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15))),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.02, vertical: size.height * 0.01),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  child: TabBar(
                    indicatorColor: AppColors.appRedColor,
                    labelColor: Colors.black,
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
                                  ? TextDecoration.none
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
                    ],
                  ),
                ),
                Flexible(
                  child: TabBarView(controller: _tabController, children: [
                    _RecipeWidget(size),

                    ///Events
                    // Container(
                    //   // height: size.height * 0.17,
                    //   child: Container(
                    //       color: Colors.white,
                    //       height: size.height * 0.6,
                    //       padding: EdgeInsets.symmetric(
                    //         vertical: size.height * 0.02,
                    //       ),
                    //       child: addDataIntoEventModel.eventList.isEmpty
                    //           ? NoDataFoundColumn(text: StringConstraint.noDataFound)
                    //           : GridView.builder(
                    //
                    //         physics: BouncingScrollPhysics(),
                    //         itemCount:
                    //             addDataIntoEventModel.eventList.length,
                    //         gridDelegate:
                    //             SliverGridDelegateWithFixedCrossAxisCount(
                    //                 crossAxisCount: 2,
                    //                 childAspectRatio: 1.1,
                    //                 crossAxisSpacing: size.width * 0.02,
                    //                 mainAxisSpacing: size.height * 0.01),
                    //         itemBuilder:
                    //             (BuildContext context, int index) {
                    //           return InkWell(
                    //               onTap: () async {
                    //                 this.setState(() {});
                    //               },
                    //               child: Stack(children: [
                    //                 Container(
                    //                   decoration: BoxDecoration(
                    //                       color: Colors.grey.shade300,
                    //                       borderRadius: BorderRadius.all(
                    //                           Radius.circular(10))),
                    //                 ),
                    //                 Stack(children: [
                    //                   Column(
                    //                     crossAxisAlignment:
                    //                         CrossAxisAlignment.start,
                    //                     children: [
                    //                       Container(
                    //                           height: size.height * 0.15,
                    //                           width: size.width,
                    //                           child: ClipRRect(
                    //                             borderRadius:
                    //                                 BorderRadius.all(
                    //                                     Radius.circular(
                    //                                         10)),
                    //                             child: Image.network(
                    //                               addDataIntoEventModel
                    //                                   .eventList[index]
                    //                                   .image
                    //                                   .toString(),
                    //                               fit: BoxFit.cover,
                    //                             ),
                    //                           )),
                    //                       Flexible(
                    //                         child: Padding(
                    //                           padding:
                    //                               EdgeInsets.all(8.0),
                    //                           child: Text(
                    //                             addDataIntoEventModel
                    //                                 .eventList[index]
                    //                                 .title
                    //                                 .toString(),
                    //                             maxLines: 1,
                    //                             style: TextStyle(
                    //                                 fontFamily: AppFont
                    //                                     .cooperMdBT,
                    //                                 fontSize: size.width *
                    //                                     0.04),
                    //                           ),
                    //                         ),
                    //                       )
                    //                     ],
                    //                   ),
                    //                   Container(
                    //                     decoration: BoxDecoration(
                    //                         borderRadius:
                    //                             BorderRadius.all(
                    //                                 Radius.circular(10)),
                    //                         gradient: LinearGradient(
                    //                           stops: [0.3, 0.7],
                    //                           begin: Alignment.topCenter,
                    //                           end: Alignment.bottomCenter,
                    //                           colors: [
                    //                             Colors.transparent,
                    //                             Colors.black38
                    //                           ],
                    //                         )),
                    //                     height: size.height * 0.15,
                    //                     width: size.width,
                    //                     child: Padding(
                    //                       padding: EdgeInsets.symmetric(
                    //                           horizontal:
                    //                               size.width * 0.008,
                    //                           vertical:
                    //                               size.height * 0.007),
                    //                       child: Row(
                    //                         mainAxisAlignment:
                    //                             MainAxisAlignment
                    //                                 .spaceBetween,
                    //                         crossAxisAlignment:
                    //                             CrossAxisAlignment.end,
                    //                         children: [
                    //                           Icon(
                    //                             Icons.edit,
                    //                             color: Colors.white,
                    //                             size: size.width * 0.05,
                    //                           ),
                    //                           InkWell(
                    //                             onTap: () {
                    //                               this.setState(() {});
                    //                             },
                    //                             child: Icon(
                    //                               Icons.delete,
                    //                               color: Colors.white,
                    //                               size: size.width * 0.05,
                    //                             ),
                    //                           ),
                    //                         ],
                    //                       ),
                    //                     ),
                    //                   )
                    //                 ])
                    //               ]));
                    //         },
                    //       )),
                    // ),
                  ]),
                ),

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
          )),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            showHostEventBottomSheet(context);
          },
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const AnimatedBottomNavigation(
          iconList: StringListConstraint.iconList),
    );
  }

  /// Recipe Widget
  recipeWidget(Size size) {
    return recipeListMain.isEmpty
        ? const NoDataFoundColumn(text: StringConstraint.noDataFound)
        : Container(
            color: Colors.white,
            height: size.height * 0.6,
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.02, horizontal: size.height * 0.01),
            child: GridView.builder(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              itemCount: recipeListMain.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0),
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                    onTap: () async {
                      AppUtils.instance.pushScreen(
                          context,
                          UpdateRecipe(
                            type: recipeListMain[index].recipeType.toString(),
                            recipeId: recipeListMain[index].id.toString(),
                            recipeName: recipeListMain[index].name.toString(),
                          ));
                    },
                    child: Stack(children: [
                      Container(
                        decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius:
                                BorderRadius.all(Radius.circular(10))),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                                //  height: size.height * 0.15,
                                width: size.width,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10)),
                                  child: ViewImage(
                                    url: '${recipeListMain[index].coverPhoto}',
                                  ),
                                )),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              //  color: Colors.yellow,
                              width: size.width,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: size.width * 0.01),
                                      child: Container(
                                        //  color: Colors.red,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              recipeListMain[index]
                                                  .name
                                                  .toString(),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: ProfileConstraint
                                                  .profileRecipeNameTextStyle(
                                                      size),
                                            ),
                                            // Row(
                                            //   children: [
                                            //     Text(
                                            //       "4.3",
                                            //       maxLines: 1,
                                            //       style: TextStyle(
                                            //           color: AppColors
                                            //               .primaryColor,
                                            //           fontFamily:
                                            //           AppFont.cooperMdBT,
                                            //           fontSize:
                                            //           size.width * 0.035),
                                            //     ),
                                            //     Icon(
                                            //       Icons.star,
                                            //       size: size.width * 0.04,
                                            //       color:
                                            //       AppColors.primaryColor,
                                            //     )
                                            //   ],
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: size.width * 0.1,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // Icon(
                                        //   Icons.lock_open,
                                        //   color: AppColors.primaryColor,
                                        //   size: size.width * 0.05,
                                        // ),

                                        // InkWell(
                                        //   onTap: () {
                                        //     // AppUtils.instance.pushScreen(context, UpdateRecipe(  type:
                                        //     // recipeListMain[index].recipeType.toString(),
                                        //     //   recipeId: recipeListMain[index].id.toString(),
                                        //     //   recipeName:
                                        //     //   recipeListMain[index].name.toString(),));
                                        //   },
                                        //   child: Icon(
                                        //     Icons.edit,
                                        //     color: Colors.black,
                                        //     size: size.width * 0.05,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),

                      ///Video Icon If Recipe is Video
                      recipeListMain[index].recipeType != "Written"
                          ? IgnorePointer(
                              child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  height: size.height * 0.15,
                                  width: size.width,
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: size.height * 0.005,
                                          horizontal: size.width * 0.01),
                                      child: Image.asset(
                                        ImageConstraint.videoIcon,
                                        width: size.height * 0.05,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )),
                            )
                          : Container(),

                      ///Delete Icon

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  gradient: LinearGradient(
                                    stops: [0.8, 0.9],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black26
                                    ],
                                  )),
                              // height: size.height * 0.15,
                              width: size.width,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          deleteRecipe(
                                              id: recipeListMain[index]
                                                  .id!
                                                  .toInt());
                                        },
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: size.width * 0.02,
                                              vertical: size.height * 0.005),
                                          child: Image.asset(
                                            ImageConstraint.deleteIcon,
                                            //  color: Colors.white,
                                            width: size.width * 0.05,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              //  color: Colors.yellow,
                              width: size.width,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: size.width * 0.01),
                                      child: Container(
                                        //  color: Colors.red,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              recipeListMain[index]
                                                  .name
                                                  .toString(),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: ProfileConstraint
                                                  .profileRecipeNameTextStyle(
                                                      size),
                                            ),
                                            // Row(
                                            //   children: [
                                            //     Text(
                                            //       "4.3",
                                            //       maxLines: 1,
                                            //       style: TextStyle(
                                            //           color: AppColors
                                            //               .primaryColor,
                                            //           fontFamily:
                                            //           AppFont.cooperMdBT,
                                            //           fontSize:
                                            //           size.width * 0.035),
                                            //     ),
                                            //     Icon(
                                            //       Icons.star,
                                            //       size: size.width * 0.04,
                                            //       color:
                                            //       AppColors.primaryColor,
                                            //     )
                                            //   ],
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: size.width * 0.1,
                                    decoration: const BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // Icon(
                                        //   Icons.lock_open,
                                        //   color: AppColors.primaryColor,
                                        //   size: size.width * 0.05,
                                        // ),

                                        // InkWell(
                                        //   onTap: () {
                                        //
                                        //   },
                                        //  child :  Icon(
                                        //     Icons.edit,
                                        //     color: Colors.black,
                                        //     size: size.width * 0.05,
                                        //   ),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ]));
              },
            ));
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
              decoration: BoxDecoration(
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
                    Container(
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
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
