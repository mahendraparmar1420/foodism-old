import 'dart:ui';

import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Events/model/bloc/event_view_bloc.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_view_response.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/event_view_state.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:info_popup/info_popup.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/animationBottomController.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/convertIntoDate.dart';
import '../../../Utils/getLanguageName.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/no_data_found.dart';
import '../../../Utils/show_host_event_bottom_sheet.dart';
import '../../Login/login_screen.dart';
import '../../Share this recipe/share_this_recipe.dart';
import '../Helper/inkwell.dart';
import '../Helper/open_container.dart';
import '../Helper/showProfileWidget.dart';
import '../Recipes/model/entity/recipe_bookmark.dart';
import 'model/bloc/bookmark_add_event_bloc.dart';
import 'model/bloc/bookmark_remove_event_bloc.dart';
import 'model/entity/bookmark_add_event_request.dart';

class EventViewScreen extends StatefulWidget {
  const EventViewScreen({
    Key? key,
    required this.slug,
    required this.title,
  }) : super(key: key);

  final String slug;
  final String title;

  @override
  State<EventViewScreen> createState() => _EventViewScreenState();
}

class _EventViewScreenState extends State<EventViewScreen> {
  bool isExpand = false;

  EventViewResponse eventViewData = EventViewResponse();
  EventViewBloc eventViewBloc = EventViewBloc();
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  BookmarkAddEventBloc bookmarkAddEventBloc = BookmarkAddEventBloc();
  BookmarkRemoveEventBloc bookmarkRemoveEventBloc = BookmarkRemoveEventBloc();
  BookmarkAddEventRequest bookmarkAddEventRequest = BookmarkAddEventRequest();
  BookmarkRemoveEventRequest bookmarkRemoveEventRequest =
      BookmarkRemoveEventRequest();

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
    eventViewBloc.eventListDs(url: widget.slug);
    eventListenerBloc();
  }

  eventListenerBloc() {
    eventViewBloc.eventState.listen((value) async {
      if (value.isCompleted()) {
        print(value.data);
        if (value.data!.success == true) {
          eventViewData = value.data!;
        }
        setState(() {});
      } else {}
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  //Event add to favourites
  addEventFavouriteListener() {
    bookmarkAddEventBloc.bookmarkAddEventState.listen((value) async {
      if (value.isCompleted()) {
        print("X1");
        if (value.data!.success == true) {
          print("X2");
          if (mounted) {
            StringListConstraint.eventBookMarkList.add(
              EventsBookMarks(
                  id: eventViewData.data!.id,
                  name: eventViewData.data!.name,
                  image: eventViewData.data!.images!.isEmpty
                      ? ""
                      : eventViewData.data!.images![0].image.toString(),
                  slug: eventViewData.data!.slug),
            );
            setState(() {});
          }
        } else if (value.data!.fail == false) {
          "You already bookmark this event".showToast(context);
        } else {
          print("X3");

          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            setState(() {
              StringListConstraint.clearData();
              AppUtils.instance.pushScreen(context, const LoginScreen(),
                  isRemoveUntil: true);
              StringListConstraint.clearData();
            });
          } else {
            print("X4");
            print(value);
          }
        }
      }
      if (value.isError()) {
        print("X5");

        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Event remove from favourites
  removeEventFavouriteListener() {
    bookmarkRemoveEventBloc.bookmarkRemoveEventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0;
              i < StringListConstraint.eventBookMarkList.length;
              i++) {
            if (StringListConstraint.eventBookMarkList[i].id ==
                eventViewData.data!.id) {
              StringListConstraint.eventBookMarkList.removeAt(i);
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
              AppUtils.instance.pushScreen(context, const LoginScreen(),
                  isRemoveUntil: true);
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
      appBar: buildAppBar(
          name: widget.title.toString(),
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      extendBody: true,
      // appBar: AppBarShow.appBarShow(color: Colors.white),
      backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
        decoration: ComponentConstraint.whiteDecoration,
        child: _viewEventWidget(size),
      ),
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

  Widget _viewEventWidget(Size size) => StreamBuilder<EventViewState>(
      stream: eventViewBloc.eventState,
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
          return viewEventWidget(size, context);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFound(size: size);
        }
        return viewEventWidget(size, context);
      });

  viewEventWidget(Size size, BuildContext context) {
    if (eventViewData.data == null) {
      return NoDataFound(size: size);
    } else {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.recipeTopColor, Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                left: size.width * 0.05,
                right: size.width * 0.05,
                bottom: size.height * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// User Profile & Recipe Image
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    OpenContainerWrapper(
                      path: "Profile",
                      transitionType: _transitionType,
                      closedBuilder:
                          (BuildContext _, VoidCallback openContainer) {
                        return ShowProfileWidget(
                          openContainer: openContainer,
                          name: eventViewData.data!.created_By!.name.toString(),
                          userImage: eventViewData.userImage == null
                              ? ""
                              : eventViewData.userImage!,
                          time: eventViewData.data!.createdAt.toString(),
                          createdId:
                              eventViewData.data!.created_By!.id.toString(),
                          creatorName:
                              eventViewData.data!.created_By!.name.toString(),
                        );
                      },
                      profileId: eventViewData.data!.created_By!.id.toString(),
                      profileName:
                          eventViewData.data!.created_By!.name.toString(),
                      type: "Home",
                      onClosed: _showMarkedAsDoneSnackbar,
                    ),

                    /// Event Image
                    OpenContainerWrapper(
                      path: "ViewImage",
                      transitionType: _transitionType,
                      closedBuilder:
                          (BuildContext _, VoidCallback openContainer) {
                        return InkWellOverlay(
                            openContainer: openContainer,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Stack(
                                children: [
                                  Container(
                                      height: size.height * 0.3,
                                      width: size.width,
                                      child: ViewImage(
                                          url: eventViewData
                                              .data!.images![0].image
                                              .toString())),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        top: size.height * 0.005,
                                        right: size.width * 0.008),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            if (getUserToken() == "") {
                                              loginOrSignupBottomSheet(context);
                                            } else {
                                              ShareThisRecipeBottomSheet(
                                                  context: context,
                                                  image: eventViewData
                                                          .data!.images!.isEmpty
                                                      ? ""
                                                      : eventViewData.data!
                                                          .images![0].image
                                                          .toString(),
                                                  time: eventViewData
                                                      .data!.createdAt
                                                      .toString(),
                                                  title: eventViewData
                                                      .data!.name
                                                      .toString(),
                                                  slug: eventViewData.data!.slug
                                                      .toString(),
                                                  id: eventViewData.data!.id
                                                      .toString(),
                                                  recipeOrEvent: "event");
                                            }
                                          },
                                          child: ClipOval(
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            child: Container(
                                              color: Colors.white60,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Image.asset(
                                                  ImageConstraint.shareCopy,
                                                  height: size.height * 0.025,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ));
                      },
                      recipeName: eventViewData.data!.name.toString(),
                      coverPhoto:
                          eventViewData.data!.images![0].image.toString(),
                      onClosed: _showMarkedAsDoneSnackbar,
                    ),
                  ],
                ),

                /// Event Date
                Padding(
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringConstraint.eventDate,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.005),
                        child: Text(
                          convertIntoDate(
                              eventViewData.data!.startDate.toString(),
                              eventViewData.data!.endDate.toString()),
                          style: ComponentConstraint.subHeaderTextStyle(size),
                        ),
                      )
                    ],
                  ),
                ),

                /// Event Time
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringConstraint.eventTime,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.005),
                        child: Text(
                          convertIntoTime(
                              eventViewData.data!.startDate.toString(),
                              eventViewData.data!.endDate.toString()),
                          style: ComponentConstraint.subHeaderTextStyle(size),
                        ),
                      )
                    ],
                  ),
                ),

                ///Event Language
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringConstraint.eventLanguage,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.005),
                        child: Text(
                          translateData(
                              eventViewData.data!.eventLanguage!.toInt()),
                          style: ComponentConstraint.subHeaderTextStyle(size),
                        ),
                      )
                    ],
                  ),
                ),

                /// Event Address
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            eventViewData.data!.eventType == "Online"
                                ? "${StringConstraint.eventLink} "
                                : StringConstraint.eventAddress,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                          eventViewData.data!.eventType == "Online"
                              ? InfoPopupWidget(
                                  contentTitle:
                                      'Unlock the link to this event by showing your interest and registering',
                                  arrowTheme: InfoPopupArrowTheme(
                                    color: AppColors.primaryColor,
                                    arrowDirection: ArrowDirection.up,
                                  ),
                                  contentTheme: const InfoPopupContentTheme(
                                    infoContainerBackgroundColor: Colors.black,
                                    infoTextStyle:
                                        TextStyle(color: Colors.white),
                                    contentPadding: EdgeInsets.all(8),
                                    contentBorderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    infoTextAlign: TextAlign.center,
                                  ),
                                  dismissTriggerBehavior:
                                      PopupDismissTriggerBehavior.anyWhere,
                                  areaBackgroundColor: Colors.transparent,
                                  indicatorOffset: Offset.zero,
                                  contentOffset: Offset.zero,
                                  onControllerCreated: (controller) {
                                    print('Info Popup Controller Created');
                                  },
                                  onAreaPressed:
                                      (InfoPopupController controller) {
                                    print('Area Pressed');
                                  },
                                  infoPopupDismissed: () {
                                    print('Info Popup Dismissed');
                                  },
                                  onLayoutMounted: (Size size) {
                                    print('Info Popup Layout Mounted');
                                  },
                                  child: Icon(
                                    Icons.info,
                                    color: AppColors.primaryColor,
                                    // color: Colors.pink,
                                  ),
                                )
                              : const SizedBox.shrink(),
                          eventViewData.data!.eventType == "Online"
                              ? Icon(
                            (!eventViewData.data!.participant!.every(
                                    (element) =>
                                element.userId.toString() !=
                                    getUserId().toString()
                              // getUserId().toString()
                            )) ||
                                (eventViewData.data!.userId.toString() ==
                                    getUserId().toString()) ? Icons.lock_open : Icons.lock_outline_rounded,
                                  color: AppColors.primaryColor,
                                  // color: Colors.pink,
                                )
                              : const SizedBox.shrink(),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.005),
                        child: eventViewData.data!.eventType == "Online"
                            ? InkWell(
                                onTap: () async {
                                  if ((!eventViewData.data!.participant!.every(
                                          (element) =>
                                              element.userId.toString() !=
                                              getUserId().toString()
                                          // getUserId().toString()
                                          )) ||
                                      (eventViewData.data!.userId.toString() ==
                                          getUserId().toString())) {
                                    var url = eventViewData
                                        .data!.onlineEventLink
                                        .toString()
                                        .toLowerCase();
                                    if (url.contains("http")) {
                                      await launchUrl(
                                        Uri.parse(url),
                                        mode: LaunchMode.externalApplication,
                                      );
                                    } else if (url.contains("https")) {
                                      await launchUrl(
                                        Uri.parse(url),
                                        mode: LaunchMode.externalApplication,
                                      );
                                    } else {
                                      await launchUrl(
                                        Uri.parse("http://$url"),
                                        mode: LaunchMode.externalApplication,
                                      );
                                    }
                                  }
                                  // await launchUrl(Uri.parse(url),mode: LaunchMode.externalApplication,);
                                },
                                child: ImageFiltered(
                                  imageFilter: ImageFilter.blur(
                                      sigmaX: ((!eventViewData
                                                      .data!.participant!
                                                      .every((element) =>
                                                              element.userId
                                                                  .toString() !=
                                                              getUserId()
                                                                  .toString()
                                                          // getUserId().toString()
                                                          )) ||
                                                  (eventViewData.data!.userId
                                                          .toString() ==
                                                      getUserId()
                                                          .toString())) ==
                                              true
                                          ? 0
                                          : 3,
                                      sigmaY: ((!eventViewData
                                                      .data!.participant!
                                                      .every((element) =>
                                                              element.userId
                                                                  .toString() !=
                                                              getUserId()
                                                                  .toString()
                                                          // getUserId().toString()
                                                          )) ||
                                                  (eventViewData.data!.userId
                                                          .toString() ==
                                                      getUserId()
                                                          .toString())) ==
                                              true
                                          ? 0
                                          : 3),
                                  child: Text(
                                    eventViewData.data!.onlineEventLink
                                        .toString()
                                        .toLowerCase(),
                                    style: TextStyle(
                                        fontFamily: AppFont.latoRegular,
                                        color: AppColors.primaryColor,
                                        fontSize: size.width * 0.04),
                                  ),
                                ),
                              )
                            : Text(
                                capitalizeAllSentence(
                                  eventViewData.data!.offlineEventAddress
                                      .toString(),
                                ),
                                style: ComponentConstraint.subHeaderTextStyle(
                                    size),
                              ),
                      )
                    ],
                  ),
                ),

                /// Event Description
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringConstraint.description,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.01),
                        child: Text(
                          capitalizeAllSentence(
                            eventViewData.data!.description.toString(),
                          ),
                          style: ComponentConstraint.subHeaderTextStyle(size),
                        ),
                      )
                    ],
                  ),
                ),

                /// Event About Host
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringConstraint.aboutHost,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.005),
                        child: Text(
                          //  eventViewData.data!.aboutHost.toString().toCapitalized(),
                          capitalizeAllSentence(
                              eventViewData.data!.aboutHost.toString()),
                          style: ComponentConstraint.subHeaderTextStyle(size),
                        ),
                      )
                    ],
                  ),
                ),

                ///Host Terms & Condition
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: size.height * 0.01),
                      child: InkWell(
                        onTap: () {
                          this.setState(() {
                            isExpand = !isExpand;
                          });
                        },
                        child: Container(
                          color: Colors.grey.shade200,
                          height: size.height * 0.08,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.03),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(StringConstraint.hostTermsCondition,
                                    style: TextStyle(
                                        fontSize: size.width * 0.045,
                                        fontFamily: AppFont.latoSemiBold,
                                        fontWeight: FontWeight.w600)),
                                Icon(
                                  isExpand
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: Colors.black54,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Visibility(
                      visible: isExpand,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            capitalizeAllSentence(
                                eventViewData.data!.termsCondition.toString()),
                            style: ComponentConstraint.subHeaderTextStyle(size),
                          ),
                        ],
                      ),
                    )
                  ],
                ),

                Padding(
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.005),
                  child: Container(
                    height: size.height * 0.001,
                    color: Colors.grey,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // InkWell(
                      //   onTap: () {
                      //     if (getUserToken() == "") {
                      //       loginOrSignupBottomSheet(context);
                      //     } else {
                      //       ShareThisRecipeBottomSheet(
                      //           context: context,
                      //           image: eventViewData.data!.images!.isEmpty
                      //               ? ""
                      //               : eventViewData.data!.images![0].image
                      //                   .toString(),
                      //           time: eventViewData.data!.createdAt
                      //               .toString(),
                      //           title:
                      //               eventViewData.data!.name.toString(),
                      //           slug: eventViewData.data!.slug.toString(),
                      //           id: eventViewData.data!.id.toString(),
                      //           recipeOrEvent: "event");
                      //     }
                      //   },
                      //   child: Image.asset(ImageConstraint.share,
                      //       height: size.height * 0.03),
                      // ),
                      Container(
                        child: Row(
                          children: [
                            /// BooKMark True
                            StringListConstraint.eventBookMarkList.every(
                                    (element) =>
                                        element.id != eventViewData.data!.id)
                                ? const SizedBox.shrink()
                                : InkWell(
                                    onTap: () {
                                      if (getUserToken() != "") {
                                        bookmarkRemoveEventRequest.eventId =
                                            eventViewData.data!.id.toString();
                                        bookmarkRemoveEventBloc
                                            .bookmarkRemoveEventDs(
                                                bookmarkRemoveEventRequest:
                                                    bookmarkRemoveEventRequest);
                                        print(bookmarkAddEventRequest.toJson());

                                        removeEventFavouriteListener();
                                      } else {
                                        loginOrSignupBottomSheet(context);
                                      }
                                    },
                                    child: Image.asset(
                                        ImageConstraint.bookmarkAdded,
                                        width: size.width * 0.06),
                                  ),

                            /// BookMark False
                            StringListConstraint.eventBookMarkList.every(
                                        (element) =>
                                            element.id !=
                                            eventViewData.data!.id) ==
                                    false
                                ? const SizedBox.shrink()
                                : InkWell(
                                    onTap: () {
                                      if (getUserToken() != "") {
                                        bookmarkAddEventRequest.eventId =
                                            eventViewData.data!.id.toString();
                                        print(bookmarkAddEventRequest.toJson());
                                        bookmarkAddEventBloc.bookmarkAddEventDs(
                                            bookmarkAddEventRequest:
                                                bookmarkAddEventRequest);
                                        addEventFavouriteListener();

                                        if (mounted) {
                                          setState(() {});
                                        }
                                      } else {
                                        loginOrSignupBottomSheet(context);
                                      }
                                    },
                                    child: Image.asset(ImageConstraint.bookmark,
                                        width: size.width * 0.06),
                                  ),
                          ],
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
    }
  }
}
