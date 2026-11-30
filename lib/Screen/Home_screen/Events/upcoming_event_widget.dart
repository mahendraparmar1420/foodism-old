import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/button_ui.dart';
import '../../../Utils/confirmationForParticipate.dart';
import '../../../Utils/convertIntoDate.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/showImage.dart';
import '../../Login/login_screen.dart';
import '../../Share this recipe/share_this_recipe.dart';
import '../Helper/inkwell.dart';
import '../Helper/open_container.dart';
import '../Helper/showProfileWidget.dart';
import '../Recipes/model/entity/recipe_bookmark.dart';
import 'event_participate_screen.dart';
import 'model/bloc/bookmark_add_event_bloc.dart';
import 'model/bloc/bookmark_remove_event_bloc.dart';
import 'model/entity/bookmark_add_event_request.dart';
import 'model/entity/event_list_response.dart';

class UpcomingEventWidget extends StatefulWidget {
  final Size size;
  final EventDataList eventDataList;
  final VoidCallback openContainer;
  const UpcomingEventWidget({Key? key,
    required this.size,
    required this.eventDataList,
    required this.openContainer
  }) : super(key: key);

  @override
  State<UpcomingEventWidget> createState() => _UpcomingEventWidgetState();
}

class _UpcomingEventWidgetState extends State<UpcomingEventWidget> {
  BookmarkAddEventBloc bookmarkAddEventBloc = BookmarkAddEventBloc();
  BookmarkRemoveEventBloc bookmarkRemoveEventBloc = BookmarkRemoveEventBloc();
  BookmarkAddEventRequest bookmarkAddEventRequest = BookmarkAddEventRequest();
  BookmarkRemoveEventRequest bookmarkRemoveEventRequest =
  BookmarkRemoveEventRequest();

  ContainerTransitionType _transitionType = ContainerTransitionType.fade;


  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  ///Event add to favourites
  addEventFavouriteListener() {
    bookmarkAddEventBloc.bookmarkAddEventState.listen((value) async {
      if (value.isCompleted()) {
        print("X1");
        if (value.data!.success == true) {
          print("X2");
          if (mounted) {
            StringListConstraint.eventBookMarkList.add(
              EventsBookMarks(
                  id: widget.eventDataList.id,
                  name: widget.eventDataList.name,
                  image: widget.eventDataList.images.toString(),
                  slug: widget.eventDataList.slug),
            );
            setState(() {});
          }
        } else if (value.data!.fail == true) {
          print("fail");
        } else {
          print("X3");

          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            setState(() {
              StringListConstraint.clearData();
              AppUtils.instance
                  .pushScreen(context, LoginScreen(), isRemoveUntil: true);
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
                widget.eventDataList.id) {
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

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return  InkWellOverlay(
        openContainer: widget.openContainer,
        child:


        Container(
      // height: widget.showUpcoming == true ?  widget.size.height * 0.65 : widget.size.height * 0.6,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(10),
              topLeft: Radius.circular(10),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.eventTopColor, Colors.white],
            )),
        width: widget.size.width,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Profile Part

              OpenContainerWrapper(
                path: "Profile",
                transitionType: _transitionType,
                closedBuilder: (BuildContext _, VoidCallback openContainer) {
                  return    ShowProfileWidget(
                    openContainer: openContainer,
                    name: widget.eventDataList.createdBy!.name.toString(),
                    userImage: widget.eventDataList.userimage.toString(),
                    time: widget.eventDataList.createdAt.toString(),
                    createdId: widget.eventDataList.createdBy!.id.toString(),
                    creatorName:
                    widget.eventDataList.createdBy!.name.toString(),

                  );


                },
                profileId: widget.eventDataList.createdBy!.id.toString(),
                profileName: widget.eventDataList.createdBy!.name.toString(),
                type: "Home",
                onClosed: _showMarkedAsDoneSnackbar,

              ),



              /// Recipe Image
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  children: [
                    Container(
                        height: size.height * 0.3,
                        width: size.width,
                        child: ViewImage(
                            url: widget.eventDataList.images!.isEmpty
                                ? ""
                                : widget.eventDataList.images![0])),

                    Padding(
                      padding: EdgeInsets.only(top: size.height * 0.005,right: size.width * 0.008),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: (){
                              if (getUserToken() == "") {
                                loginOrSignupBottomSheet(context);
                              } else {
                                ShareThisRecipeBottomSheet(
                                    context: context,
                                    image: widget.eventDataList.images!.isEmpty
                                        ? ""
                                        : widget.eventDataList.images![0]
                                        .toString(),
                                    time: widget.eventDataList.createdAt.toString(),
                                    title: widget.eventDataList.name.toString(),
                                    slug: widget.eventDataList.slug.toString(),
                                    id: widget.eventDataList.id.toString(),
                                    recipeOrEvent: "event");
                              }
                            },
                            child: ClipOval(
                              clipBehavior: Clip.antiAliasWithSaveLayer,
                              child: Container(
                                color: Colors.white60,
                                child: Padding(
                                  padding:  EdgeInsets.all(5.0),
                                  child: Image.asset(ImageConstraint.shareCopy,height: size.height * 0.025,),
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

              /// Event Name
              Padding(
                padding: EdgeInsets.only(
                    top: size.height * 0.01, bottom: size.height * 0.01),
                child: Text(
                  capitalizeAllSentence(
                    widget.eventDataList.name.toString(),
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  textAlign: TextAlign.justify,
                  style: ProfileConstraint.profileRecipeNameTextStyle(size),
                ),
              ),

              buildRowEvent(
                  data: convertIntoDate(
                      widget.eventDataList.startDate.toString(),
                      widget.eventDataList.endDate.toString()),
                  iconData: Icons.date_range_outlined),
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                child: buildRowEvent(
                    data: convertIntoTime(
                        widget.eventDataList.startDate.toString(),
                        widget.eventDataList.endDate.toString()),
                    iconData: Icons.access_time),
              ),

              buildRowEvent(
                  data: widget.eventDataList.eventType != "Offline"
                      ? capitalizeAllSentence(widget.eventDataList.eventType.toString())
                      : capitalizeAllSentence(widget.eventDataList.offlineEventAddress.toString(),),
                  iconData: widget.eventDataList.eventType != "Offline"
                      ? Icons.contact_mail_outlined
                      : Icons.location_on
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  getDifferenceBetweenStartToNow(widget.eventDataList.startDate.toString()) < 0 && widget.eventDataList.createdBy!.id.toString() != getUserId() ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    child: ButtonUI(
                      width: size.width*0.27,
                      radius: 12,
                      text: " ${!widget.eventDataList.participant!.every((element) => element.userId.toString() != getUserId().toString()) ? "Interested" : "Interested?"}",
                      textColor: Colors.white,
                      cardBackgroundColor: !widget.eventDataList.participant!.every((element) => element.userId.toString() != getUserId().toString()) ? Colors.black :AppColors.primaryColor,
                      isIcon: false,
                      onTap: () async {
                        if(getUserToken() == "")
                        {
                          loginOrSignupBottomSheet(context);
                        }
                        else if(!widget.eventDataList.participant!.every((element) => element.userId.toString() != getUserId().toString()))
                        {
                        }
                        else {
                          confirmationParticipate(
                              context, widget.eventDataList.id);
                        }

                      },
                    ),
                  ) : Container(height: size.height * 0.01,),
                    // ElevatedButton(
                    //   onPressed: () {
                    //     if(getUserToken() == "")
                    //     {
                    //       loginOrSignupBottomSheet(context);
                    //     }
                    //     else if(!widget.eventDataList.participant!.every((element) => element.userId.toString() != getUserId().toString()))
                    //     {
                    //     }
                    //     else {
                    //       confirmationParticipate(
                    //           context, widget.eventDataList.id);
                    //     }
                    //   },
                    //   child: Text(
                    //       " ${!widget.eventDataList.participant!.every((element) => element.userId.toString() != getUserId().toString()) ? "Interested" : "Interested?"}"),
                    //   style: ElevatedButton.styleFrom(
                    //       shape:
                    //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    //       primary: !widget.eventDataList.participant!.every((element) => element.userId.toString() != getUserId().toString()) ? Colors.black :AppColors.primaryColor),
                    // ),
                  // ) : Container(),

    //               OpenContainerWrapper(
    // path: "ParticipateUserList",
    // transitionType: _transitionType,
    // closedBuilder: (BuildContext _, VoidCallback openContainer) {
    // return
    //   InkWellOverlay(
    //     openContainer: widget.openContainer,
    //     child :
    InkWell(
      onTap: (){
    if (getUserToken() != "") {
        AppUtils.instance.pushScreen(context, EventParticipateScreen(id: widget.eventDataList.id.toString(),));
    } else {
      loginOrSignupBottomSheet(context);
    }
      },
      child: Padding(
                      padding:  EdgeInsets.symmetric(vertical: size.height * 0.005),
                      child: Container(
                        child: Stack(
                          children: [
                            widget.eventDataList.participant!.length >= 1 ?
                            Padding(
                              padding:
                              EdgeInsets.only(left: size.width * 0.08),
                              child: SizedBox(
                                  height: size.height * 0.05,
                                  child: ShowParticipateImage(widget.eventDataList.participant![0].participatedUserImage.toString())
                              ),
                            )
                                : Container(),
                            widget.eventDataList.participant!.length >= 2 ?
                            Padding(
                              padding:
                              EdgeInsets.only(left: size.width * 0.16),
                              child: SizedBox(
                                  height: size.height * 0.05,
                                  child: ShowParticipateImage(widget.eventDataList.participant![1].participatedUserImage.toString())
                              ),
                            )
                                : Container(),
                            widget.eventDataList.participant!.length >= 3
                                ?
                            Padding(
                              padding:
                              EdgeInsets.only(left: size.width * 0.24),
                              child: SizedBox(
                                  height: size.height * 0.05,
                                  child: ShowParticipateImage(widget.eventDataList.participant![2].participatedUserImage.toString())
                              ),
                            )
                                : Container(),
                            widget.eventDataList.participant!.length >= 4 ?
                            Padding(
                                padding: EdgeInsets.only(
                                    left: size.width * 0.38),
                                child: SizedBox(
                                    height: size.height * 0.05,
                                    child: Center(
                                        child: Text(
                                          "+ ${widget.eventDataList.participant!.length - 3}",
                                          style: TextStyle(
                                              fontSize: size.width * 0.035,
                                              fontFamily: AppFont.latoSemiBold),
                                        ))))
                                : Container()
                          ],
                        ),
                      ),
          ),
    ),
    //   );
    // },
    //   eventID: widget.eventDataList.id.toString(),
    //   type: "Home",
    //   onClosed: _showMarkedAsDoneSnackbar,
    //
    // ),
                ],
              ) ,

              /// Divider Of Bookmark and Event
              // Padding(
              //   padding: EdgeInsets.only(left:size.width*0.013,bottom: size.height * 0.01,top: size.height*0.005),
              //   child: Container(
              //     height: size.height * 0.002,
              //     color: Colors.grey,
              //   ),
              // ),
              Padding(
                padding:  EdgeInsets.only(bottom: size.height * 0.005),
                child: Container(
                  height: size.height * 0.001,
                  color: Colors.grey,
                ),
              ),

              /// Divider Of Bookmark and Event
              SizedBox(
                height: size.height * 0.035,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // InkWell(
                    //     onTap: () {
                    //       if(getUserToken() == "")
                    //       {
                    //         loginOrSignupBottomSheet(context);
                    //       }
                    //       else {
                    //         ShareThisRecipeBottomSheet(
                    //             context: context,
                    //             image: widget.eventDataList.images!.isEmpty
                    //                 ? ""
                    //                 : widget.eventDataList.images![0]
                    //                 .toString(),
                    //             time: widget.eventDataList.createdAt.toString(),
                    //             title: widget.eventDataList.name.toString(),
                    //             slug: widget.eventDataList.slug.toString(),
                    //             id: widget.eventDataList.id.toString(),
                    //             recipeOrEvent: "event");
                    //       }
                    //     },
                    //     child: Image.asset(ImageConstraint.share)),
                    Container(
                      child: Row(
                        children: [
                          /// BooKMark True
                          StringListConstraint.eventBookMarkList.every(
                                  (element) =>
                              element.id != widget.eventDataList.id)
                              ? SizedBox.shrink()
                              : InkWell(
                            onTap: () {
                              if (getUserToken() != "") {
                                bookmarkRemoveEventRequest.eventId =
                                    widget.eventDataList.id.toString();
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
                                  widget.eventDataList.id) ==
                              false
                              ? SizedBox.shrink()
                              : InkWell(
                            onTap: () {
                              if (getUserToken() != "") {
                                bookmarkAddEventRequest.eventId =
                                    widget.eventDataList.id.toString();
                                print(bookmarkAddEventRequest.toJson());
                                bookmarkAddEventBloc.bookmarkAddEventDs(
                                    bookmarkAddEventRequest:
                                    bookmarkAddEventRequest);
                                addEventFavouriteListener();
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
        )));
  }

  buildRowEvent({required IconData iconData, required String data}) {
    return Row(
      children: [
        Icon(iconData),
        Flexible(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              capitalizeAllSentence(data),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ComponentConstraint.subHeaderBlackTextStyle(
                  MediaQuery.of(context).size),
            ),
          ),
        ),
      ],
    );
  }
}
