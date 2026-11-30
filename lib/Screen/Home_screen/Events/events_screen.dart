import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Filter%20Utils/mode_Filter.dart';
import 'package:foodism/Screen/Home_screen/Events/model/bloc/event_list_bloc.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_response.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/event_list_state.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/bottomNavigationController.dart';
import 'package:foodism/Utils/bottomsheet_header.dart';
import 'package:foodism/Utils/subRadioList.dart';
import 'package:foodism/no_data_found.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/buildElevatedButton.dart';
import '../../../Utils/buildRedButton.dart';
import '../../../Utils/custom_loader.dart';
import 'package:animate_icons/animate_icons.dart';
import '../../City/entity/city_response.dart';
import '../Helper/open_container.dart';

int? eventSort;

class BuildEvents extends StatefulWidget {
  const BuildEvents({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  State<BuildEvents> createState() => _BuildEventsState();
}

class _BuildEventsState extends State<BuildEvents> {
  late AnimateIconController c1;
  bool showUpcoming = true;

  List<String> modeSelectedValue = [];
  int pageCount = 0;
  ScrollController scrollController = ScrollController();
  EventListBloc eventListBloc = EventListBloc();
  EventListResponse eventListResponse = EventListResponse();
  EventListRequest eventListRequest = EventListRequest();
  List<EventDataList> eventListMain = [];
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  List<CityData> cityListMain = [];
  List<int> selectedCityList = [];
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
    eventSort = null;
    getData();
    scrollController.addListener(_scrollListener);
    c1 = AnimateIconController();
  }

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  bool loader = false;

  void _onRefresh() async {
    print("on refresh");
    loader = true;
    pageCount = 0;
    eventListMain.clear();
    getData();
    loader = false;
    _refreshController.refreshCompleted(resetFooterState: true);
  }

  void _onLoading() async {
    if (eventListMain.length < eventListResponse.data!.meta!.total!) {
      getData();
      _refreshController.loadComplete();
    } else {
      _refreshController.loadNoData();
    }
  }

  _scrollListener() {
    if (scrollController.position.atEdge) {
      if (scrollController.position.pixels != 0) {
        if (eventListMain.length < eventListResponse.data!.meta!.total!) {
          getData();
        }
      }
    }
  }

  getData() {
    pageCount = pageCount + 1;
    eventListRequest.eventList = startDateController.text.isNotEmpty
        ? "custom"
        : showUpcoming == true
            ? "upcoming"
            : "current";
    eventListRequest.limit = "10";
    eventListRequest.page = pageCount.toString();
    eventListRequest.order = eventSort == 0 ? "u2c" : "c2u";
    eventListRequest.event_type =
        modeSelectedValue.isEmpty ? [] : modeSelectedValue;
    eventListRequest.strDate =
        satedDate(startDateController.text).replaceAll('-', "");
    eventListRequest.endDate =
        satedDate(endDateController.text).replaceAll('-', "");
    print(eventListRequest.toJson().toString());
    eventListBloc.eventListDs(eventListRequest: eventListRequest);
    eventListenerBloc();
  }

  eventListenerBloc() {
    eventListBloc.eventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.data!.isNotEmpty) {
          // recipeListMain.clear();
          eventListResponse = value.data!;
          for (int i = 0; i < value.data!.data!.data!.length; i++) {
            if (eventListMain.every(
                (element) => element.id != value.data!.data!.data![i].id)) {
              eventListMain.add(value.data!.data!.data![i]);
            }
          }
          if (mounted) {
            setState(() {});
          }
        } else {
          // APIMessageStringConstants.rowNotFound.showToast(context);
        }
      }
      if (value.isError()) {
        print("ERRRORROROROROOROROOROROR ${value.error}");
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
            enableTwoLevel: false,
            controller: _refreshController,
            onRefresh: _onRefresh,
            onLoading: _onLoading,
            //  footer:

            footer: CustomFooter(
              builder: (BuildContext context, LoadStatus? mode) {
                Widget body;
                if (mode == LoadStatus.idle) {
                  body = CircularProgressIndicator(color: AppColors.appRedColor);

                } else if (mode == LoadStatus.loading) {
                  body =
                      CircularProgressIndicator(color: AppColors.appRedColor);
                } else if (mode == LoadStatus.failed) {
                  body = Text(
                    eventListMain.isEmpty ? "" : StringConstraint.loadRetry,
                    style: RefreshIndicatorClass.refreshIndicatorText(context),
                  );
                } else if (mode == LoadStatus.canLoading) {
                  body = Text(
                    eventListMain.isEmpty ? "" : StringConstraint.releaseToLoad,
                    style: RefreshIndicatorClass.refreshIndicatorText(context),
                  );
                } else {
                  body = Text(
                    eventListMain.isEmpty ? "" : StringConstraint.letsKetchupSoon,
                    style: RefreshIndicatorClass.refreshIndicatorText(context),
                  );
                }
                return Container(
                  height: 55.0,
                  child: Center(child: body),
                );
              },
            ),

            //RefreshIndicatorClass.RefreshIndicatorFooter(),
            header: RefreshIndicatorClass.refreshIndicatorHeader(),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  Container(
                    color: AppColors.lightRed,
                    // height: widget.size.height * 0.08,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: widget.size.width * 0.8,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                /// Upcoming Events
                                Flexible(
                                  child: BuildElevatedRounded(
                                      text: StringConstraint.upcomingEvents,
                                      onTap: () {
                                        if (showUpcoming == false) {
                                          setState(() {
                                            showUpcoming = true;
                                            eventListMain.clear();
                                            pageCount = 0;
                                            getData();
                                          });
                                        }
                                      },
                                      background: showUpcoming == true
                                          ? AppColors.appRedColor
                                          : Colors.white,
                                      textColor: showUpcoming == true
                                          ? Colors.white
                                          : Colors.black,
                                      whichData: StringConstraint.events),
                                ),

                                /// Ongoing Events
                                Flexible(
                                  child: BuildElevatedRounded(
                                      text: StringConstraint.ongoingEvents,
                                      onTap: () {
                                        if (showUpcoming == true) {
                                          setState(() {
                                            showUpcoming = false;
                                            eventListMain.clear();
                                            pageCount = 0;
                                            getData();
                                          });
                                        }
                                      },
                                      background: showUpcoming == false
                                          ? AppColors.appRedColor
                                          : Colors.white,
                                      textColor: showUpcoming == false
                                          ? Colors.white
                                          : Colors.black,
                                      whichData: StringConstraint.events),
                                ),
                              ],
                            ),
                          ),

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
                              modelSheetView();
                              print("Tapped");
                              return true;
                            },
                            onEndIconPress: () {
                              modelSheetView();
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
                  _viewEventWidget(MediaQuery.of(context).size)

                  /// All Build List
                ],
              ),
            ),
          ),
        ));
  }

  Widget _viewEventWidget(Size size) => StreamBuilder<EventListState>(
      stream: eventListBloc.eventState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return eventListMain.isEmpty
              ? ListView.separated(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) => const NewsCardSkelton(),
            separatorBuilder: (context, index) =>
            const SizedBox(height: defaultPadding),
          )
              : viewEventWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return viewEventWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return eventListMain.isNotEmpty
              ? CustomLoader(size: size.width * 0.2)
              : NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return viewEventWidget(size);
      });

  Widget viewEventWidget(size) {
    return eventListMain.isEmpty
        ? Column(
            children: [
              SizedBox(height: size.height * 0.15),
              NoDataFoundColumn(text: StringConstraint.noDataFound),
            ],
          )
        : ListView.separated(
          itemCount: eventListMain.length,
          shrinkWrap: true,
          physics: PageScrollPhysics(),
          itemBuilder: (context, index) {
            print(eventListMain[index].createdBy!.id.toString());
            return OpenContainerWrapper(
              path: "Event",
              transitionType: _transitionType,
              closedBuilder: (BuildContext _, VoidCallback openContainer) {
                return  UpcomingEventsView(
                  size: MediaQuery.of(context).size,
                  eventDataList: eventListMain[index],
                  showUpcoming: showUpcoming,
                );
              },
              onClosed: _showMarkedAsDoneSnackbar,
             // type: eventListMain[index].recipeType.toString(),
              recipeName: eventListMain[index].name.toString(),
              recipeId: eventListMain[index].id.toString(),
            );


          },
          separatorBuilder: (context, index) {
            return SizedBox(
              height: 0,
            );
          },
        );
  }



  /// Model Bottom Sheet Event View
  modelSheetView() {
    int selectedFilter = 0;
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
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
                      eventListMain.clear();
                      pageCount = 0;
                      startDateController = TextEditingController(text: "");
                      endDateController = TextEditingController(text: "");
                      modeSelectedValue.clear();
                      eventSort = null;
                      Navigator.pop(context);
                      getData();
                    },
                    text:
                        "${StringConstraint.eventFilter}",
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
                              padding: EdgeInsets.only(left: size.width * 0.02),
                              child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: StringListConstraint
                                      .eventMainFilterList.length,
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
                                              .eventMainFilterList[index],
                                          textAlign: TextAlign.justify,
                                          style: TextStyle(
                                              fontSize: size.width * 0.04,
                                              fontFamily: AppFont.latoRegular,
                                              fontWeight:  selectedFilter == index
                                                  ? FontWeight.w600 : FontWeight.w500,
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
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10))),
                            child: selectedFilter == 0
                                ? ModeFilter(
                                    size: size,
                                    list: StringListConstraint.modeFilter,
                                    selectedList: modeSelectedValue)
                                : selectedFilter == 1
                                    ? Column(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.03,
                                                vertical: size.height * 0.02),
                                            child: TextField(
                                              onTap: () {
                                                _selectDate(context);
                                              },
                                              style: TextStyle(
                                                  color: Colors.black),
                                              readOnly: true,
                                              // cursorColor: AppColors.appbarColor,
                                              controller: startDateController,
                                              decoration: InputDecoration(
                                                // fillColor: AppColors.lightGrey,
                                                // filled: true,
                                                labelText: "Start Date",
                                                labelStyle: ProfileConstraint
                                                    .searchHintTextStyle(size),
                                                // fillColor: Colors.white,
                                                //
                                                // filled: true,
                                                prefixIcon: Icon(
                                                  Icons.date_range,
                                                  color: Colors.black54,
                                                ),
                                                border: InputBorder.none,

                                                contentPadding:
                                                    EdgeInsets.fromLTRB(
                                                        14, 0, 14, 14),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.03),
                                            child: TextField(
                                              onTap: () {
                                                if (startDateController
                                                    .text.isNotEmpty) {
                                                  _endDate(context);
                                                } else {
                                                  "Select a Start Date"
                                                      .showToast(context);
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                }
                                              },
                                              style: TextStyle(
                                                  color: Colors.black),
                                              readOnly: true,
                                              // cursorColor: AppColors.appbarColor,
                                              controller: endDateController,
                                              decoration: InputDecoration(
                                                // fillColor: AppColors.lightGrey,
                                                // filled: true,
                                                labelText: "End Date",
                                                labelStyle: ProfileConstraint
                                                    .searchHintTextStyle(size),
                                                // fillColor: Colors.white,
                                                //
                                                // filled: true,
                                                prefixIcon: Icon(
                                                  Icons.date_range,
                                                  color: Colors.black54,
                                                ),
                                                border: InputBorder.none,

                                                contentPadding:
                                                    EdgeInsets.fromLTRB(
                                                        14, 0, 14, 14),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : SubRadioListType(
                                        size: size,
                                        list: StringListConstraint
                                            .sortEventFilter,
                                        data: eventSort)),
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
                            eventListMain.clear();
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

  filterCity(value) {
    cityListMain.clear();
    if (value == "") {
      for (int i = 0; i < StringListConstraint.cityData.length; i++) {
        cityListMain.add(CityData(
          id: StringListConstraint.cityData[i].id,
          state: StringListConstraint.cityData[i].state,
          name: StringListConstraint.cityData[i].name,
        ));
        if (mounted) {
          setState(() {});
        }
      }
    } else {
      for (int i = 0; i < StringListConstraint.cityData.length; i++) {
        if (StringListConstraint.cityData[i].name
            .toString()
            .toLowerCase()
            .contains(value.toLowerCase())) {
          cityListMain.add(CityData(
            id: StringListConstraint.cityData[i].id,
            state: StringListConstraint.cityData[i].state,
            name: StringListConstraint.cityData[i].name,
          ));
        }
        if (mounted) {
          setState(() {});
        }
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor, // <-- SEE HERE
              onPrimary: AppColors.lightGrey, // <-- SEE HERE
              onSurface: Colors.black, // <-- SEE HERE
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      firstDate: DateTime(1900),
      lastDate: DateTime(2300),
    );
    if (picked != null) {
      setState(() {
        startDateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _endDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor, // <-- SEE HERE
              onPrimary: AppColors.lightGrey, // <-- SEE HERE
              onSurface: Colors.black, // <-- SEE HERE
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                primary: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      firstDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      lastDate: DateTime(2200),
    );
    if (picked != null) {
      setState(() {
        // dateController.text = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(picked);
        // dateShowController.text = dateController.text;
        endDateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
