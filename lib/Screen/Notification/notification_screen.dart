import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Notification/Model/bloc/notification_list_bloc.dart';
import 'package:foodism/Screen/Notification/Model/entity/notification_list_request.dart';
import 'package:foodism/Screen/Notification/Model/state/notification_list_state.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/no_data_found.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

import '../../Constraint/component_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/bottomNavigationController.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/loginOrSignup.dart';
import '../../Utils/show_host_event_bottom_sheet.dart';
import '../../Utils/tab_controller.dart';
import '../../Utils/time_zone_get.dart';
import 'Model/bloc/notification_read_bloc.dart';
import 'Model/entity/notification_list_response.dart';
import 'Model/entity/notification_read_request.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  ///GetNotificationList
  NotificationListBloc notificationListBloc = NotificationListBloc();
  NotificationListRequest notificationListRequest = NotificationListRequest();
  List<NotificationList> notificationList = [];
  int pageCount = 0;
  int totalNotification = 0;

  ///Read Notification
  NotificationReadBloc notificationReadBloc = NotificationReadBloc();
  NotificationReadRequest notificationReadRequest = NotificationReadRequest();

  ///ScrollController
  ScrollController notificationScrollController = ScrollController();

  @override
  void initState() {
    getData();
    notificationScrollController.addListener(_notificationScrollListener);
    super.initState();
  }

  _notificationScrollListener() {
    if (notificationScrollController.position.atEdge) {
      print("X3");
      if (notificationScrollController.position.pixels != 0) {
        if (notificationList.length < totalNotification) {
          getData();
        }
      }
    }
  }

  getData() {
    pageCount = pageCount + 1;
    notificationListRequest.page = pageCount.toString();
    notificationListRequest.limit = "15";
    notificationListBloc.recipeListDS(
        notificationListRequest: notificationListRequest);
    notificationListBlocListen();
  }

  ///Notification List
  notificationListBlocListen() {
    notificationListBloc.notificationState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          totalNotification = value.data!.meta!.total!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (notificationList
                .every((element) => element.id != value.data!.data![i].id)) {
              notificationList.add(value.data!.data![i]);
            }
            // if (mounted) {
            setState(() {});
          }
          // }
        } else {}
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  notificationReadBlocListen(String id) {
    notificationReadBloc.notificationState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0; i < notificationList.length; i++) {
            if (notificationList[i].id.toString() == id.toString()) {
              notificationList[i].readFlag = "Y";
            }
            setState(() {});
          }
        }

        setState(() {});
      } else {}
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // var a = "2023-01-06T13:24:39.000+00:00";
    // final strToDateTime = DateTime.parse(a);
    // final convertLocal = strToDateTime.toLocal();
    // final time = DateTime.now().toLocal();
    // var count = time
    //     .difference(convertLocal)
    //     .inMinutes;
    // var second = time
    //     .difference(convertLocal)
    //     .inSeconds;
    // print("Hello => $second");

    Size size = MediaQuery.of(context).size;
    return Scaffold(
      extendBody: true,
      appBar: buildAppBar(
          name: "${StringConstraint.notification}s",
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      // backgroundColor: AppColors.scaffoldBackGroundColor,
      // appBar: AppBarShow.appBarShow(color: Colors.white),
      body: Container(
        decoration: ComponentConstraint.whiteDecoration,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
          child: _notificationWidget(size),
        ),
      ),
      floatingActionButton:
      Provider.of<BottomNavigationController>(context, listen: false)
          .scrollPosition ==
          false
          ? Visibility(
        visible: MediaQuery.of(context).viewInsets.bottom == 0.0,
        child: FloatingActionButton(
        //  key: mainIntro.floatingButtonKey,
          onPressed: () {
            // Navigator.push(context, MaterialPageRoute(builder: (context)=>const TestingIntro()));
            // AppUtils.instance.pushScreen(context, const TestingIntro());
            if (getUserToken() == "") {
              loginOrSignupBottomSheet(context);
            } else {
              showHostEventBottomSheet(context);
            }
          },
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add),
        ),
      )
          : Container(),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.miniCenterDocked,
      bottomNavigationBar:
        AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }

  /// Product Grid View Stream Class
  Widget _notificationWidget(Size size) => StreamBuilder<NotificationListState>(
      stream: notificationListBloc.notificationState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return notificationList.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : notificationWidget(size, true);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return notificationWidget(size, false);
        }
        if (snapshot.data?.isError() ?? false) {
          return notificationList.isEmpty
              ? const Center(
                  child: NoDataFoundColumn(text: StringConstraint.noDataFound))
              : const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return notificationWidget(size, false);
      });

  Widget notificationWidget(Size size, bool loader) {
    return SingleChildScrollView(
      controller: notificationScrollController,
      child: Padding(
        padding: EdgeInsets.only(bottom: size.height * 0.1),
        child: Column(
          children: [
            ListView.builder(
                padding: const EdgeInsets.all(0),
                itemCount: notificationList.length,
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      notificationReadRequest.updateTime =
                          DateTime.now().toUtc().toString().split('.').first;
                      notificationReadRequest.readFlag = "Y";
                      notificationReadBloc.recipeListDS(
                          id: notificationList[index].id.toString(),
                          notificationReadRequest: notificationReadRequest);
                      notificationReadBlocListen(
                          notificationList[index].id.toString());
                    },
                    child: Card(
                      elevation: 5,
                      // elevation: ,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.01,
                            vertical: size.height * 0.005),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(notificationList[index].title.toString(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: NotificationWidget.notificationHeading(
                                    size: size,
                                    color:
                                        notificationList[index].readFlag == "Y"
                                            ? Colors.grey.shade600
                                            : Colors.black)),
                            // Padding(
                            //   padding: EdgeInsets.symmetric(
                            //       vertical: size.height * 0.005),
                            //   child: Text(
                            //       notificationList[index]
                            //           .description
                            //           .toString(),
                            //       maxLines: 2,
                            //       overflow: TextOverflow.ellipsis,
                            //       style:
                            //           NotificationWidget.notificationSubHeading(
                            //               size: size,
                            //               color: notificationList[index]
                            //                           .readFlag ==
                            //                       "Y"
                            //                   ? Colors.grey.shade600
                            //                   : Colors.black)),
                            // ),

                            // Padding(
                            //   padding: EdgeInsets.symmetric(
                            //            vertical: size.height * 0.005),
                            //   child:  ReadMoreText(notificationList[index].description.toString(),
                            //     trimLines: 2,
                            //     style: NotificationWidget.notificationSubHeading(size: size, color: notificationList[index].readFlag == "Y" ? Colors.grey.shade600 : Colors.black),
                            //     colorClickableText: AppColors.primaryColor,
                            //     trimMode: TrimMode.Line,
                            //     trimCollapsedText: ' Show More',
                            //     trimExpandedText: ' Show Less ',
                            //   ),
                            // ),


                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.005),
                          child: ExpandableText(
                            notificationList[index].description.toString(),
                            style:  NotificationWidget.notificationSubHeading(size: size, color: notificationList[index].readFlag == "Y" ? Colors.grey.shade600 : Colors.black),
                            expandText: 'Show more',
                            expanded: false,
                            onExpandedChanged: (bool){
                              if( notificationList[index].readFlag == "N") {
                                notificationReadRequest.updateTime =
                                    DateTime
                                        .now()
                                        .toUtc()
                                        .toString()
                                        .split('.')
                                        .first;
                                notificationReadRequest.readFlag = "Y";
                                notificationReadBloc.recipeListDS(
                                    id: notificationList[index].id.toString(),
                                    notificationReadRequest: notificationReadRequest);
                                notificationReadBlocListen(
                                    notificationList[index].id.toString());
                              }
                            },
                            maxLines: 2,
                            linkColor: AppColors.primaryColor,
                            animation: true,
                            collapseOnTextTap: false,
                            expandOnTextTap: false,
                            prefixStyle: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),

                            Text(
                              // timezone(DateTime.parse("2023-01-06T08:11:36.000+00:00")),
                              timezone(notificationList[index]
                                  .createdTime
                                  .toString()),
                              style: NotificationWidget.notificationTime(
                                  size: size),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
            loader == true ? CustomLoader(size: size.width * 0.15) : Container()
          ],
        ),
      ),
    );
  }
}
