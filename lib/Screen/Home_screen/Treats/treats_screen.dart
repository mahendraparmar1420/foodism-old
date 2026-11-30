import 'package:animate_icons/animate_icons.dart';
import 'package:animations/animations.dart';
import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:foodism/Screen/Home_screen/Treats/treat_view_widget.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/bottomNavigationController.dart';
import 'package:foodism/no_data_found.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:video_player/video_player.dart';

import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Filter Utils/treat_category_filter.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/bottomsheet_header.dart';
import '../../../Utils/buildRedButton.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/tab_controller.dart';
import '../Helper/open_container.dart';
import 'model/bloc/treat_add_bookmark_bloc.dart';
import 'model/bloc/treat_list_bloc.dart';
import 'model/bloc/treat_remove_bookmark_bloc.dart';
import 'model/entity/treat_list_request.dart';
import 'model/entity/vlog_list_reponse.dart';
import 'model/state/treat_list_state.dart';

int? eventSort;

class BuildVlogs extends StatefulWidget {
  const BuildVlogs({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  State<BuildVlogs> createState() => _BuildVlogsState();
}

class _BuildVlogsState extends State<BuildVlogs> {
  late AnimateIconController c1;
  bool showUpcoming = true;
  List<String> modeSelectedValue = [];
  int pageCount = 0;
  int total = 0;
  int bookMarkIndex = 0;
  late final BetterVideoPlayerController controller;

  // bool bookmarkAdded = false;
  ScrollController _scrollController = ScrollController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();

  TreatListBloc vlogListBloc = TreatListBloc();
  TreatListRequest treatListRequest = TreatListRequest();
  List<TreatListData> vlogListMain = [];
  TreatBookMarkAddBloc treatBookMarkAddBloc = TreatBookMarkAddBloc();
  TreatBookMarkRemoveBloc treatBookMarkRemoveBloc = TreatBookMarkRemoveBloc();
  final ContainerTransitionType _transitionType = ContainerTransitionType.fade;
  List<String> treatSelectedValue = [];

  VideoPlayerController? videoPlayerController;

  void _showMarkedAsDoneSnackBar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
    eventSort = null;
    _scrollController.addListener(_scrollListener);
    c1 = AnimateIconController();
  }

  @override
  void dispose() {
    super.dispose();
  }

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  GlobalKey globalKey = GlobalKey();
  bool loader = false;

  void _onRefresh() async {
    print("on refresh");
    loader = true;
    pageCount = 0;
    vlogListMain.clear();
    getData();
    loader = false;
    _refreshController.refreshCompleted(resetFooterState: true);
  }

  void _onLoading() async {
    if (vlogListMain.length < total) {
      getData();
      _refreshController.loadComplete();
    } else {
      _refreshController.loadNoData();
    }
  }

  getData() {
    pageCount = pageCount + 1;
    treatListRequest.treatList = treatSelectedValue;

    treatListRequest.page = pageCount.toString();
    treatListRequest.limit = "10";
    vlogListBloc.treatListDs(treatListRequest: treatListRequest);
    vlogListBlocListen();
  }

  _scrollListener() {
    if (_scrollController.position.atEdge) {
      if (_scrollController.position.pixels != 0) {
        if (vlogListMain.length < total) {
          getData();
        }
      }
    }
  }

  /// treat listener
  vlogListBlocListen() {
    print("v1");
    vlogListBloc.treatState.listen((value) async {
      print("v2");
      if (value.isCompleted()) {
        print("v3");
        if (value.data!.data!.isNotEmpty) {
          print("v4");
          // recipeListMain.clear();
          total = value.data!.meta!.total!;
          print("v5");

          for (int i = 0; i < value.data!.data!.length; i++) {
            print("v6");

            if (vlogListMain
                .every((element) => element.id != value.data!.data![i].id)) {
              print("v7");
              vlogListMain.add(value.data!.data![i]);
              print("v8");
            }
          }
          if (mounted) {
            setState(() {});
          }
        } else {
          // if (value.data!.errors![0].message ==
          //     "E_UNAUTHORIZED_ACCESS: Unauthorized access") {
          //   // StringConstraint.unAuthorisedText.showToast(context);
          //   // Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.home, 0);
          //   // AppUtils.instance.popScreen(context);
          //   SharedPref.localStorage.remove(SharedPrefConstraint.token);
          // }
        }
      }
      if (value.isError()) {
        print("value error is ${value.isError}");
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  _onStartScroll(ScrollMetrics metrics) {}

  _onUpdateScroll(ScrollMetrics metrics) {
    Provider.of<BottomNavigationController>(context, listen: false)
        .changeController(true);
  }

  _onEndScroll(ScrollMetrics metrics) {
    Provider.of<BottomNavigationController>(context, listen: false)
        .changeController(false);
  }

  @override
  Widget build(BuildContext context) {

    if(Provider.of<RecipeTreatChangeNotifier>(context,listen: true).recipeTreat.id != null)
    {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        for(int i = 0; i< vlogListMain.length ; i++)
        {
          if(vlogListMain[i].id == Provider.of<RecipeTreatChangeNotifier>(context,listen: false).recipeTreat.id)
          {
            vlogListMain[i].reaction = Provider.of<RecipeTreatChangeNotifier>(context,listen: false).recipeTreat.reaction;
            vlogListMain[i].treatViewCount = Provider.of<RecipeTreatChangeNotifier>(context,listen: false).recipeTreat.count;
            Provider.of<RecipeTreatChangeNotifier>(context,listen: false).changeRecipeTreatValue(RecipeTreatModel());
            break;

          }
        }
      });
    }

    return NotificationListener<UserScrollNotification>(
        onNotification: (notification) {
          // if(notification.direction == ScrollDirection.idle){
          //   Provider.of<BottomNavigationController>(context, listen: false)
          //       .changeController(true);
          // }
          if (notification.direction == ScrollDirection.forward) {
            Provider.of<BottomNavigationController>(context, listen: false)
                .changeController(false);
          }
          if (notification.direction == ScrollDirection.reverse) {
            Provider.of<BottomNavigationController>(context, listen: false)
                .changeController(true);
          }
          return true;
        },
        // NotificationListener<ScrollNotification>(
        //   onNotification: (scrollNotification) {
        //     if (scrollNotification is ScrollStartNotification) {
        //       _onStartScroll(scrollNotification.metrics);
        //     } else if (scrollNotification is ScrollUpdateNotification) {
        //       _onUpdateScroll(scrollNotification.metrics);
        //     } else if (scrollNotification is ScrollEndNotification) {
        //       _onEndScroll(scrollNotification.metrics);
        //     }
        //     return true;
        //   },
        child: Expanded(
            child: SmartRefresher(
          enablePullUp: true,
          controller: _refreshController,
          enableTwoLevel: true,
          onRefresh: _onRefresh,
          onLoading: _onLoading,
          footer: CustomFooter(
            builder: (BuildContext context, LoadStatus? mode) {
              Widget body;
              if (mode == LoadStatus.idle) {
                body = CircularProgressIndicator(color: AppColors.appRedColor);
              } else if (mode == LoadStatus.loading) {
                body = CircularProgressIndicator(color: AppColors.appRedColor);
              } else if (mode == LoadStatus.failed) {
                body = Text(
                  "Load Failed!Click retry!",
                  style: RefreshIndicatorClass.refreshIndicatorText(context),
                );
              } else if (mode == LoadStatus.canLoading) {
                body = Text(
                  "release to load more",
                  style: RefreshIndicatorClass.refreshIndicatorText(context),
                );
              } else {
                body = Text(
                  vlogListMain.isEmpty ? "" : StringConstraint.letsKetchupSoon,
                  style: RefreshIndicatorClass.refreshIndicatorText(context),
                );
              }
              return Container(
                height: 55.0,
                child: Center(child: body),
              );
            },
          ),
          header: RefreshIndicatorClass.refreshIndicatorHeader(),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(children: [
              Container(
                color: AppColors.lightRed,
                // height: widget.size.height * 0.08,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ///Filter Button
                      // InkWell(
                      //   onTap: () {
                      //     modelSheetView();
                      //   },
                      //   child: Padding(
                      //     padding: EdgeInsets.symmetric(
                      //         horizontal: widget.size.width * 0.025),
                      //     child: Icon(
                      //       Icons.filter_alt_outlined,
                      //       color: Colors.black,
                      //       size: widget.size.width * 0.08,
                      //     ),
                      //   ),
                      // ),
                      AnimateIcons(
                        startIcon: Icons.filter_alt_outlined,
                        endIcon: Icons.filter_alt_outlined,
                        onStartIconPress: () {
                          treatFilterView();
                          print("Tapped");
                          return true;
                        },
                        onEndIconPress: () {
                          treatFilterView();
                          print("Tapped1");
                          return true;
                        },
                        controller: c1,
                        startIconColor: Colors.black,
                        endIconColor: Colors.black,
                        size: widget.size.width * 0.08,
                      )
                    ],
                  ),
                ),
              ),
              _VlogListWidget(widget.size),

            ],),

          ),
        )));
  }

  ///  Stream Class
  Widget _VlogListWidget(Size size) => StreamBuilder<treatListState>(
      stream: vlogListBloc.treatState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return vlogListMain.isEmpty && loader == false
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : vlogWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return vlogWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return vlogListMain.isNotEmpty && loader == false
              ? CustomLoader(size: size.width * 0.2)
              : NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return vlogWidget(size);
      });

  /// treat widget
  vlogWidget(size) {
    return vlogListMain.isEmpty
        ? Column(
            children: [
              SizedBox(height: size.height * 0.15),
              NoDataFoundColumn(text: StringConstraint.noDataFound),
            ],
          )
        : Padding(
            padding: EdgeInsets.only(
                bottom: Provider.of<BottomNavigationController>(context,
                                listen: false)
                            .scrollPosition ==
                        true
                    ? size.height * 0.05
                    : 0.0),
            child: Container(
              child: ListView.separated(
                itemCount: vlogListMain.length,
                shrinkWrap: true,
                physics: PageScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return OpenContainerWrapper(
                    path: "Treats",
                    transitionType: _transitionType,
                    closedBuilder:
                        (BuildContext _, VoidCallback openContainer) {
                      return TreatViewWidget(
                        openContainer: openContainer,
                        index: index,
                        size: size,
                        treatList: vlogListMain[index],
                      );
                    },
                    onClosed: _showMarkedAsDoneSnackBar,
                    treatId: vlogListMain[index].id.toString(),
                    treatName: vlogListMain[index].title.toString(),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(
                    height: 0,
                  );
                },
              ),
            ));
  }
  ///Treat Filter
  treatFilterView() {
    int selectedFilter = 0;
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery
              .of(context)
              .size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Container(
                  height: size.height * 0.72,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(15),
                          topLeft: Radius.circular(15))),
                  child: Column(
                    children: [
                      BottomSheetHeader(
                        size: size,
                        onTap: () {
                          Navigator.pop(context);
                        },
                        onFilterTapped: () {
                          setState(() {
                            pageCount = 0;
                            vlogListMain.clear();
                            getData();
                          });
                        },
                        text:
                        StringConstraint.treatsFilter,
                        showFilterIcon: true,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: size.width * 0.3,
                            height: size.height * 0.55,
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                      left: size.width * 0.02),
                                  child: ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: StringListConstraint
                                          .treatsMainFilterList.length,
                                      itemBuilder: (context, index) {
                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              selectedFilter = index;
                                            });
                                          },
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.01,
                                                vertical: size.height * 0.01),
                                            child: Text(
                                              StringListConstraint
                                                  .treatsMainFilterList[index],
                                              textAlign: TextAlign.justify,
                                              style: TextStyle(
                                                  fontSize: size.width * 0.04,
                                                  fontFamily: AppFont
                                                      .latoRegular,
                                                  fontWeight: selectedFilter ==
                                                      index
                                                      ? FontWeight.w600
                                                      : FontWeight.w500,
                                                  decoration:
                                                  selectedFilter == index
                                                      ? TextDecoration.underline
                                                      : TextDecoration.none,
                                                  decorationColor:
                                                  selectedFilter == index
                                                      ? AppColors.appRedColor
                                                      : Colors.transparent,
                                                  decorationThickness: 2),
                                            ),
                                          ),
                                        );
                                      }),
                                )
                              ],
                            ),
                          ),
                          Expanded(
                            child: Container(
                                width: size.width * 0.7,
                                height: size.height * 0.55,
                                decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        topRight: Radius.circular(10))),
                                child: TreatsCategoryFilter(
                                    size: size,
                                    list: StringListConstraint
                                        .treatCategoryList,
                                    selectedList: treatSelectedValue)),
                          )
                        ],
                      ),
                      buildButton(
                        size: size,
                        fontSize: 0.05,
                        heightSize: 0.06,
                        widthSize: 0.9,
                        text: StringConstraint.apply,
                        onTap: () {
                          setState(() {
                            pageCount = 0;
                            vlogListMain.clear();
                            getData();
                          });
                          Navigator.pop(context);
                        },
                      ),

                    ],
                  ),
                );
              });
        });
  }
}
