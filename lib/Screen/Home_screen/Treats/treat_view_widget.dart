import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feed_reaction/widgets/emoji_reaction.dart';
import 'package:marquee/marquee.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../Login/login_screen.dart';
import '../Events/upcoming_events_view.dart';
import '../Helper/inkwell.dart';
import '../Helper/open_container.dart';
import '../Helper/reaction_data.dart';
import '../Helper/showProfileWidget.dart';
import '../Recipes/model/entity/recipe_bookmark.dart';
import 'model/bloc/treat_add_bookmark_bloc.dart';
import 'model/bloc/treat_add_reaction_bloc.dart';
import 'model/bloc/treat_remove_bookmark_bloc.dart';
import 'model/entity/treat_add_reaction_request.dart';
import 'model/entity/treat_add_reaction_response.dart';
import 'model/entity/vlog_list_reponse.dart';

class TreatViewWidget extends StatefulWidget {
  final Size size;
  final TreatListData treatList;
  final int index;
  final VoidCallback openContainer;

  const TreatViewWidget(
      {Key? key,
      required this.size,
      required this.treatList,
      required this.index,
      required this.openContainer})
      : super(key: key);

  @override
  State<TreatViewWidget> createState() => _TreatViewWidgetState();
}

class _TreatViewWidgetState extends State<TreatViewWidget> {
  TreatBookMarkAddBloc treatBookMarkAddBloc = TreatBookMarkAddBloc();
  TreatBookMarkRemoveBloc treatBookMarkRemoveBloc = TreatBookMarkRemoveBloc();
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  ///Emoji
  int i = 0;

  /// Add Treats Reaction
  TreatAddReactionBloc treatAddReactionBloc = TreatAddReactionBloc();
  TreatAddReactionResponse treatAddReactionResponse =
      TreatAddReactionResponse();
  TreatReactionRequest treatReactionRequest = TreatReactionRequest();

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  /// Reaction Widget
  treatReactionListener({required String reaction}) {
    treatAddReactionBloc.treatAddReactionState.listen((value) {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          widget.treatList.reaction = reaction;
          setState(() {});
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Recipe Add To favourites
  addFavouriteListener() {
    treatBookMarkAddBloc.treatBookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          if (mounted) {
            StringListConstraint.treatBookMarkList.add(
              TreatsBookMarks(
                  id: widget.treatList.id,
                  name: widget.treatList.title,
                  image: widget.treatList.coverPhoto,
                  treatType: widget.treatList.treatType),
            );
            setState(() {});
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
          } else {}
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  removeFavouriteListener() {
    treatBookMarkRemoveBloc.treatBookMarkState.listen((value) async {
      if (value.isCompleted()) {
        print("::::::::::::::::::::${value.data!.toJson()}");
        if (value.data!.success == true) {
          for (int i = 0;
              i < StringListConstraint.treatBookMarkList.length;
              i++) {
            if (StringListConstraint.treatBookMarkList[i].id ==
                widget.treatList.id) {
              StringListConstraint.treatBookMarkList.removeAt(i);
            }
            // if (mounted) {
            setState(() {});
            // }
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
          } else {}
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.treatList.reactions!.isNotEmpty) {
      while (i < widget.treatList.reactions!.length) {
        print(i);
        if (widget.treatList.reactions![i] == widget.treatList.reaction) {
          widget.treatList.reactions!.removeAt(i);
          break;
        } else {
          i++;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return InkWellOverlay(
        openContainer: widget.openContainer,
        child: Container(
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(10), topLeft: Radius.circular(10)),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.recipeTopColor, Colors.white],
              )),
          width: widget.size.width,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: widget.size.width * 0.04),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                /// Show Profile

                OpenContainerWrapper(
                  path: "Profile",
                  transitionType: _transitionType,
                  closedBuilder: (BuildContext _, VoidCallback openContainer) {
                    return ShowProfileWidget(
                      openContainer: openContainer,
                      userImage: widget.treatList.userimage!.isEmpty
                          ? ""
                          : widget.treatList.userimage![0].imagePath.toString(),
                      name: widget.treatList.createdBy!.name.toString(),
                      time: widget.treatList.createdAt.toString(),
                      createdId: widget.treatList.createdBy!.id.toString(),
                      creatorName: widget.treatList.createdBy!.name.toString(),
                    );
                  },
                  profileId: widget.treatList.createdBy!.id.toString(),
                  profileName: widget.treatList.createdBy!.name.toString(),
                  type: "Home",
                  onClosed: _showMarkedAsDoneSnackbar,
                ),

                /// Title of Vlogs
                Padding(
                  padding: EdgeInsets.only(
                      top: size.height * 0.00, bottom: size.height * 0.01),
                  child: Text(
                    widget.treatList.title.toString(),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    textAlign: TextAlign.justify,
                    style: ProfileConstraint.profileRecipeNameTextStyle(size),
                  ),
                ),

                ///Short description
                // Padding(
                //   padding: EdgeInsets.only(
                //     bottom: size.height * 0.01,
                //   ),
                //   child: ReadMoreText(
                //     widget.treatList.location.toString(),
                //     textAlign: TextAlign.justify,
                //     style: TreatController.locationTextStyle(size),
                //     trimLines: 2,
                //     colorClickableText: AppColors.appRedColor,
                //     trimMode: TrimMode.Line,
                //     trimCollapsedText: 'Show more',
                //     trimExpandedText: ' Show less',
                //     moreStyle:  TreatController.locationTextStyle(size),
                //   ),
                // ),
                Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.01),
                  child: Text(
                    widget.treatList.treatCategory.toString(),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    textAlign: TextAlign.justify,
                    style: TreatController.locationTextStyle(size),
                  ),
                ),

                /// Treat Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: size.width,
                          height: size.height * 0.3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: const LinearGradient(
                              stops: [0.8, 0.9],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black38],
                            ),
                          ),
                          child: Stack(
                            children: [
                              SizedBox(
                                width: size.width,
                                height: size.height * 0.3,
                                child: ViewImage(
                                  url: widget.treatList.coverPhoto.toString(),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                    top: size.height * 0.005,
                                    right: size.width * 0.008),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(),
                                    // Row(
                                    //   mainAxisAlignment: MainAxisAlignment.end,
                                    //   children: [
                                    //     InkWell(
                                    //       onTap: () {
                                    //         if (getUserToken() == "") {
                                    //           loginOrSignupBottomSheet(context);
                                    //         } else {
                                    //           StringConstraint.comingSoon
                                    //               .showToast(context);
                                    //           // ShareThisRecipeBottomSheet(
                                    //           //     context: context,
                                    //           //     image:
                                    //           //     widget.recipeList.coverPhoto.toString(),
                                    //           //     time:
                                    //           //     widget.recipeList.createdAt.toString(),
                                    //           //     slug: widget.recipeList.slug.toString(),
                                    //           //     title: widget.recipeList.name!,
                                    //           //     id: widget.recipeList.id.toString(),
                                    //           //     recipeOrEvent: "recipe");
                                    //         }
                                    //       },
                                    //       child: ClipOval(
                                    //         clipBehavior:
                                    //             Clip.antiAliasWithSaveLayer,
                                    //         child: Container(
                                    //           color: Colors.white60,
                                    //           child: Padding(
                                    //             padding:
                                    //                 const EdgeInsets.all(5.0),
                                    //             child: Image.asset(
                                    //               ImageConstraint.shareCopy,
                                    //               height: size.height * 0.025,
                                    //             ),
                                    //           ),
                                    //         ),
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          bottom: size.height * 0.015,
                                          left: size.width * 0.02,
                                          right: size.width * 0.02),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            // "2 Views",
                                            widget.treatList.treatViewCount == 0
                                                ? ""
                                                : "${widget.treatList.treatViewCount} ${widget.treatList.treatViewCount == 1 ? "View" : "Views"}",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontFamily: AppFont.latoRegular,
                                                fontSize: size.width * 0.035),
                                          ),
                                          Text(
                                            "",
                                            // "20 min",
                                            // "${widget.recipeList.cookingTime} min",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontFamily: AppFont.latoRegular,
                                                fontSize: size.width * 0.035),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Center(
                                child: Container(
                                  child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: size.width * 0.01,
                                          vertical: size.height * 0.005),
                                      child: Image.asset(
                                        ImageConstraint.videoIcon,
                                        width: size.width * 0.2,
                                        color: Colors.white,
                                      )),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// Recipe Emoji and Made It Text
                Padding(
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.002),
                  child: SizedBox(
                    height: size.height * 0.045,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Row(
                            children: [
                              ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      widget.treatList.reactions!.length < 3
                                          ? widget.treatList.reactions!.length
                                          : 3,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: size.width * 0.008,
                                          vertical: size.height * 0.002),
                                      child: Image.asset(
                                        widget.treatList.reactions![index] ==
                                                StringConstraint.oneThousand
                                            ? TreatEmoji.oneThousand
                                            : widget.treatList
                                                        .reactions![index] ==
                                                    StringConstraint.amazed
                                                ? TreatEmoji.amazed
                                                : widget.treatList.reactions![
                                                            index] ==
                                                        StringConstraint
                                                            .loveColor
                                                    ? TreatEmoji.loveColor
                                                    : widget.treatList
                                                                    .reactions![
                                                                index] ==
                                                            StringConstraint.meh
                                                        ? TreatEmoji.meh
                                                        : TreatEmoji.rock,
                                        height: size.height * 0.01,
                                        // width: size.width * 0.08,
                                        fit: BoxFit.fitHeight,
                                      ),
                                    );
                                  }),
                              Visibility(
                                visible: widget.treatList.reactions!.length > 3
                                    ? true
                                    : false,
                                child: Text(
                                  " + ${widget.treatList.reactions!.length - 3} ${widget.treatList.reactions!.length == 4 ? "Other" : "Others"}",
                                  style: TextStyle(
                                      fontSize: size.width * 0.035,
                                      fontFamily: AppFont.latoRegular),
                                ),
                              ),
                            ],
                          ),
                        ),
                        widget.treatList.location.toString() == ""
                            ? Container()
                            : Expanded(
                                child: Row(
                                  children: [
                                    Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: size.height * 0.007),
                                        child: Image.asset(
                                          ImageConstraint.location,
                                        )),
                                    Flexible(
                                        child: Marquee(
                                      text:
                                          widget.treatList.location.toString(),
                                      style: TreatController
                                          .marqueeLocationTextStyle(size),
                                      scrollAxis: Axis.horizontal,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      blankSpace: 10.0,
                                      // velocity: 100.0,
                                      pauseAfterRound:
                                          const Duration(seconds: 1),
                                      startPadding: 0.0,
                                      accelerationDuration:
                                          const Duration(seconds: 1),
                                      accelerationCurve: Curves.linear,
                                      decelerationDuration:
                                          const Duration(milliseconds: 500),
                                      decelerationCurve: Curves.easeOut,
                                    )),
                                  ],
                                ),
                              ),
                      ],
                    ),
                  ),
                ),

                /// Divider Of Bookmark and Share
                Container(
                  height: size.height * 0.001,
                  color: Colors.grey,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Treat Emoji
                    FlutterFeedReaction(
                      reactions: treatEmoji,
                      dragSpace: size.width * 0.15,
                      containerWidth: size.width * 0.9,
                      onReactionSelected: (val) {
                        if (getUserToken() == "") {
                          loginOrSignupBottomSheet(context);
                        } else {
                          treatReactionRequest.reaction = val.name;
                          treatReactionRequest.treatId =
                              widget.treatList.id.toString();
                          treatAddReactionBloc.treatAddReactionDS(
                              treatReactionRequest: treatReactionRequest);
                          treatReactionListener(reaction: val.name);
                        }
                        if (mounted) {
                          setState(() {});
                        }
                      },
                      onPressed: () {
                        if (getUserToken() == "") {
                          loginOrSignupBottomSheet(context);
                        } else {
                          treatReactionRequest.reaction =
                              StringConstraint.loveColor;
                          treatReactionRequest.treatId =
                              widget.treatList.id.toString();
                          treatAddReactionBloc.treatAddReactionDS(
                              treatReactionRequest: treatReactionRequest);
                          treatReactionListener(
                              reaction: StringConstraint.loveColor);
                        }
                      },
                      prefix: Container(
                          // width: size.width * 0.1,
                          height: size.height * 0.045,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.008,
                                vertical: size.height * 0.002),
                            child: Image.asset(
                              widget.treatList.reaction == null
                                  ? TreatEmoji.loveLine
                                  : widget.treatList.reaction ==
                                          StringConstraint.oneThousand
                                      ? TreatEmoji.oneThousand
                                      : widget.treatList.reaction ==
                                              StringConstraint.amazed
                                          ? TreatEmoji.amazed
                                          : widget.treatList.reaction ==
                                                  StringConstraint.loveColor
                                              ? TreatEmoji.loveColor
                                              : widget.treatList.reaction ==
                                                      StringConstraint.meh
                                                  ? TreatEmoji.meh
                                                  : TreatEmoji.rock,
                              height: size.height * 0.01,
                              fit: BoxFit.fitHeight,
                            ),
                          )),
                    ),

                    Row(
                      children: [
                        /// BookMark
                        StringListConstraint.treatBookMarkList.every(
                                (element) => element.id != widget.treatList.id)
                            ? const SizedBox.shrink()
                            : InkWell(
                                onTap: () {
                                  if (getUserToken() != "") {
                                    treatBookMarkRemoveBloc
                                        .recipeRemoveBookMarkDs(
                                            url: "${widget.treatList.id}");
                                    removeFavouriteListener();
                                  } else {
                                    loginOrSignupBottomSheet(context);
                                  }
                                },
                                child: Image.asset(
                                    ImageConstraint.bookmarkAdded,
                                    width: size.width * 0.06),
                              ),

                        /// BookMark False
                        StringListConstraint.treatBookMarkList.every(
                                    (element) =>
                                        element.id != widget.treatList.id) ==
                                false
                            ? const SizedBox.shrink()
                            : InkWell(
                                onTap: () {
                                  if (getUserToken() != "") {
                                    treatBookMarkAddBloc.recipeAddBookMarkDs(
                                        url: "${widget.treatList.id}");
                                    addFavouriteListener();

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
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}
