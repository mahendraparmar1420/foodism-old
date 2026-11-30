import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feed_reaction/widgets/emoji_reaction.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Following%20Page/model/bloc/follow_add_bloc.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/follow_request.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Screen/Home_screen/Helper/reaction_data.dart';
import 'package:foodism/Screen/Home_screen/Helper/showProfileWidget.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_bookmark.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_request.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Share%20this%20recipe/share_this_recipe.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/loginOrSignup.dart';
import '../Recipes/model/bloc/recipe_addbookmark_bloc.dart';
import '../Recipes/model/bloc/recipe_reaction_bloc.dart';
import '../Recipes/model/bloc/recipe_removebookmark_bloc.dart';
import '../Recipes/model/entity/recipe_list_response.dart';
import '../Recipes/model/entity/recipe_reaction_response.dart';
import 'inkwell.dart';
import 'open_container.dart';

class RecipeViewWidget extends StatefulWidget {
  const RecipeViewWidget(
      {Key? key,
      required this.size,
      required this.onTranslatePress,
      required this.recipeList,
      required this.text,
      required this.value,
      required this.index,
      required this.translateIndex,
      this.openContainer})
      : super(key: key);

  final Size size;
  final GestureTapCallback onTranslatePress;
  final RecipeList recipeList;
  final String text;
  final bool value;
  final int index;
  final int translateIndex;
  final VoidCallback? openContainer;

  @override
  State<RecipeViewWidget> createState() => _RecipeViewWidgetState();
}

class _RecipeViewWidgetState extends State<RecipeViewWidget> {
  int? blockUser, reportUser;
  FollowRequest followRequest = FollowRequest();
  FollowBloc followAddBloc = FollowBloc();

  RecipeAddBookMarkBloc recipeAddBookMarkBloc = RecipeAddBookMarkBloc();
  RecipeRemoveBookMarkBloc recipeRemoveBookMarkBloc =
      RecipeRemoveBookMarkBloc();
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  /// Add Recipe Reaction
  RecipeReactionBloc recipeReactionBloc = RecipeReactionBloc();
  RecipeReactionResponse recipeReactionResponse = RecipeReactionResponse();
  RecipeReactionRequest recipeReactionRequest = RecipeReactionRequest();

  ///Emoji
  int i = 0;

  List<String> recipeEmoji = [];

  /// Reaction Widget
  recipeReactionListener({required String reaction}) {
    recipeReactionBloc.bookMarkState.listen((value) {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          widget.recipeList.reaction = reaction;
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
    recipeAddBookMarkBloc.bookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          if (mounted) {
            StringListConstraint.recipeBookMarkList.add(
              RecipeBookMarks(
                  id: widget.recipeList.id,
                  name: widget.recipeList.name,
                  image: widget.recipeList.coverPhoto,
                  recipeType: widget.recipeList.recipeType,
                  slug: widget.recipeList.slug),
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
    recipeRemoveBookMarkBloc.bookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          for (int i = 0;
              i < StringListConstraint.recipeBookMarkList.length;
              i++) {
            if (StringListConstraint.recipeBookMarkList[i].id ==
                widget.recipeList.id) {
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
    // recipeEmoji = widget.recipeList.reactions!;
    if (widget.recipeList.reactions!.isNotEmpty) {
      while (i < widget.recipeList.reactions!.length) {
        // print(i);
        if (widget.recipeList.reactions![i] == widget.recipeList.reaction) {
          widget.recipeList.reactions!.removeAt(i);
          break;
        } else {
          i++;
        }
      }
    }
  }

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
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
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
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
                    userImage: widget.recipeList.userImage!.isEmpty
                        ? ""
                        : widget.recipeList.userImage![0].imagePath.toString(),
                    name: widget.recipeList.userName.toString(),
                    time: widget.recipeList.createdAt.toString(),
                    createdId: widget.recipeList.createdBy!.id.toString(),
                    creatorName: widget.recipeList.createdBy!.name.toString(),
                    index: widget.index.toString(),
                  );
                },
                profileId: widget.recipeList.createdBy!.id.toString(),
                profileName: widget.recipeList.createdBy!.name.toString(),
                type: "Home",
                onClosed: _showMarkedAsDoneSnackbar,
              ),

              ///Short Description for Receipe
              ///NEW

              Padding(
                padding: EdgeInsets.only(
                    top: widget.recipeList.language == null ||
                            widget.recipeList.language == "English" ||
                            widget.recipeList.language == "ENG"
                        ? size.height * 0.00
                        : size.height * 0.00,
                    bottom: widget.recipeList.language == null ||
                            widget.recipeList.language == "English" ||
                            widget.recipeList.language == "ENG"
                        ? size.height * 0.01
                        : size.height * 0.01),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        capitalizeAllSentence(
                            widget.recipeList.name.toString()),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        textAlign: TextAlign.justify,
                        style:
                            ProfileConstraint.profileRecipeNameTextStyle(size),
                      ),
                    ),
                    widget.recipeList.language == null ||
                            widget.recipeList.language == "English" ||
                            widget.recipeList.language == "ENG"
                        ? Container()
                        : InkWell(
                            onTap: widget.onTranslatePress,
                            child: Padding(
                              padding:
                                  EdgeInsets.only(right: size.width * 0.03),
                              child: Card(
                                  elevation: 5,
                                  // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: Icon(
                                      Icons.translate_rounded,
                                      size: size.width * 0.05,
                                    ),
                                  )),
                            )),
                  ],
                ),
              ),

              // /// Short Description for Receipe
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Expanded(
              //       child: Padding(
              //         padding: EdgeInsets.only(
              //             top: size.height * 0.0, bottom:
              //         widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ?
              //         size.height * 0.01 : size.height * 0.0),
              //         child: Text(
              //           capitalizeAllSentence(
              //               widget.recipeList.name.toString()
              //           ),
              //
              //           overflow: TextOverflow.ellipsis,
              //           maxLines: 1,
              //           textAlign: TextAlign.justify,
              //           style: ProfileConstraint.profileRecipeNameTextStyle(size),
              //         ),
              //       ),
              //     ),
              //
              //    widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ? Container() :
              //     Padding(
              //       padding: EdgeInsets.only(
              //           top: size.height * 0.00, bottom: size.height * 0.01),
              //       child: Row(
              //         children: [
              //           InkWell(
              //             onTap: widget.onTranslatePress,
              //             child: Container(
              //               child: Row(
              //                 children: [
              //                   Icon(Icons.translate,color: Colors.blue),
              //                 //   Text(
              //                 //    // "🌐 ${widget.text} ",
              //                 // widget.text,
              //                 //     style: TextStyle(
              //                 //         fontFamily: AppFont.latoSemiBold,
              //                 //         color: AppColors.primaryColor),
              //                 //   ),
              //                 ],
              //               ),
              //             ),
              //           ),
              //           widget.value == true && widget.index == widget.translateIndex  ?
              //           SizedBox(
              //               height: size.height * 0.013,
              //               width: size.width * 0.03,
              //               child: CircularProgressIndicator(strokeWidth: 1.5,color: AppColors.primaryColor,))
              //               : Container(),
              //         ],
              //       ),
              //     ),
              //
              //   ],
              // ),

              ///OLD
              // Padding(
              //   padding: EdgeInsets.only(
              //       top: size.height * 0.0, bottom:
              //   widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ?
              //   size.height * 0.01 : size.height * 0.0),
              //   child: Text(
              //     capitalizeAllSentence(widget.recipeList.name.toString()),
              //
              //     overflow: TextOverflow.ellipsis,
              //     maxLines: 1,
              //     textAlign: TextAlign.justify,
              //     style: ProfileConstraint.profileRecipeNameTextStyle(size),
              //   ),
              // ),

              // /// Short Description for Receipe
              // widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ? Container() : Padding(
              //   padding: EdgeInsets.only(
              //       top: size.height * 0.00, bottom: size.height * 0.01),
              //   child: Row(
              //     children: [
              //       InkWell(
              //         onTap: widget.onTranslatePress,
              //         child: Container(
              //           child: Text(
              //             "🌐 ${widget.text} ",
              //             style: TextStyle(
              //                 fontFamily: AppFont.latoSemiBold,
              //                 color: AppColors.primaryColor),
              //           ),
              //         ),
              //       ),
              //       widget.value == true && widget.index == widget.translateIndex  ?
              //       SizedBox(
              //           height: size.height * 0.013,
              //           width: size.width * 0.03,
              //           child: CircularProgressIndicator(strokeWidth: 1.5,color: AppColors.primaryColor,))
              //           : Container(),
              //     ],
              //   ),
              // ),

              /// Recipe Image
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: SizedBox(
                        width: size.width,
                        height: size.height * 0.3,
                        child: Stack(
                          children: [
                            SizedBox(
                              width: size.width,
                              height: size.height * 0.3,
                              child: ViewImage(
                                url: widget.recipeList.coverPhoto.toString(),
                              ),
                            ),
                            widget.recipeList.recipeType != "Written"
                                ? Center(
                                    child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.01,
                                            vertical: size.height * 0.005),
                                        child: Image.asset(
                                          ImageConstraint.videoIcon,
                                          width: size.width * 0.15,
                                          color: Colors.white,
                                        )),
                                  )
                                : Container(),
                            Container(
                              width: size.width,
                              height: size.height * 0.3,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: const LinearGradient(
                                    stops: [0.8, 0.9],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black38
                                    ],
                                  )),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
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
                                                  image: widget
                                                      .recipeList.coverPhoto
                                                      .toString(),
                                                  time: widget
                                                      .recipeList.createdAt
                                                      .toString(),
                                                  slug: widget.recipeList.slug
                                                      .toString(),
                                                  title:
                                                      widget.recipeList.name!,
                                                  id: widget.recipeList.id
                                                      .toString(),
                                                  recipeOrEvent: "recipe");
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
                                          widget.recipeList.recipeViewCount == 0
                                              ? ""
                                              : "${widget.recipeList.recipeViewCount} ${widget.recipeList.recipeViewCount == 1 ? "View" : "Views"}",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontFamily: AppFont.latoRegular,
                                              fontSize: size.width * 0.035),
                                        ),
                                        Text(
                                          "${widget.recipeList.cookingTime} min",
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
                child: widget.recipeList.reactions!.isEmpty
                    ? Container()
                    : SizedBox(
                        height: size.height * 0.045,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              child: Row(
                                children: [
                                  ListView.builder(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: widget.recipeList.reactions!
                                                  .length <
                                              3
                                          ? widget.recipeList.reactions!.length
                                          : 3,
                                      itemBuilder: (context, index) {
                                        return
                                            // widget.recipeList.reactions![index] == "Love-Like" && widget.recipeList.reaction == "Love-Like" ? Container()  : widget.recipeList.reactions![index] == "Yummy" && widget.recipeList.reaction == "Yummy" ? Container() : widget.recipeList.reactions![index] == "Chef" && widget.recipeList.reactions == "Chef" ? Container() : widget.recipeList.reactions![index] == "Drool" && widget.recipeList.reaction == "Drool" ? Container() : widget.recipeList.reactions![index] == "Spicy" && widget.recipeList.reaction == "Spicy" ? Container() :
                                            Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: size.width * 0.003,
                                              vertical: size.height * 0.007),
                                          child: Image.asset(
                                            widget.recipeList
                                                        .reactions![index] ==
                                                    "LoveLike"
                                                ? EmojiWithOutOutline.loveLike
                                                : widget.recipeList.reactions![
                                                            index] ==
                                                        "Yummy"
                                                    ? EmojiWithOutOutline
                                                        .yummyTaste
                                                    : widget.recipeList
                                                                    .reactions![
                                                                index] ==
                                                            "Chef"
                                                        ? EmojiWithOutOutline
                                                            .chef
                                                        : widget.recipeList
                                                                        .reactions![
                                                                    index] ==
                                                                "Drool"
                                                            ? EmojiWithOutOutline
                                                                .drool
                                                            : EmojiWithOutOutline
                                                                .hotSpicy,
                                            height: size.height * 0.01,
                                            fit: BoxFit.contain,
                                          ),
                                        );
                                      }),
                                  Visibility(
                                    visible:
                                        widget.recipeList.reactions!.length > 3
                                            ? true
                                            : false,
                                    child: Text(
                                      " + ${widget.recipeList.reactions!.length - 3} ${widget.recipeList.reactions!.length == 4 ? "Other" : "Others"}",
                                      style: TextStyle(
                                          fontSize: size.width * 0.035,
                                          fontFamily: AppFont.latoRegular),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
              ),

              /// Divider Of Bookmark and Emoji
              Container(
                height: size.height * 0.001,
                color: Colors.grey,
              ),

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Row(
              //       children: [
              //         FlutterFeedReaction(
              //           reactions: reaction2,
              //           dragSpace: size.width * 0.15,
              //           containerWidth: size.width * 0.9,
              //           onReactionSelected: (val) {
              //             if (getUserToken() == "") {
              //               loginOrSignupBottomSheet(context);
              //             } else {
              //               recipeReactionRequest.reaction = val.name;
              //               recipeReactionRequest.recipeId =
              //                   widget.recipeList.id.toString();
              //               recipeReactionBloc.recipeReactionDs(
              //                   recipeReactionRequest: recipeReactionRequest);
              //               recipeReactionListener(reaction: val.name);
              //             }
              //             if (mounted) {
              //               setState(() {});
              //             }
              //           },
              //           onPressed: () {
              //             if (getUserToken() == "") {
              //               loginOrSignupBottomSheet(context);
              //             } else {
              //               recipeReactionRequest.reaction = "LoveLike";
              //               recipeReactionRequest.recipeId =
              //                   widget.recipeList.id.toString();
              //               recipeReactionBloc.recipeReactionDs(
              //                   recipeReactionRequest: recipeReactionRequest);
              //               recipeReactionListener(reaction: "LoveLike");
              //             }
              //           },
              //           prefix: Padding(
              //             padding: EdgeInsets.symmetric(
              //               horizontal: size.width * 0.003,),
              //             child: Image.asset(
              //               width: size.width * 0.08,
              //               widget.recipeList.reaction == null
              //                   ? ImageConstraint.likeThick
              //                   : widget.recipeList.reaction == "LoveLike"
              //                   ? EmojiWithOutOutline.loveLike
              //                   : widget.recipeList.reaction == "Yummy"
              //                   ? EmojiWithOutOutline.yummyTaste
              //                   : widget.recipeList.reaction ==
              //                   "Chef"
              //                   ? EmojiWithOutOutline.chef
              //                   : widget.recipeList.reaction ==
              //                   "Drool"
              //                   ? EmojiWithOutOutline.drool
              //                   : EmojiWithOutOutline
              //                   .hotSpicy,
              //             ),
              //           ),
              //         ),
              //
              //         // InkWell(
              //         //     onTap: widget.onTapLike,
              //         //     child: Image.asset(ImageConstraint.like,)),
              //         Padding(
              //           padding:
              //           EdgeInsets.symmetric(horizontal: size.width * 0.02),
              //           child: InkWell(
              //               onTap: () async {
              //                 if (getUserToken() == "") {
              //                   loginOrSignupBottomSheet(context);
              //                 } else {
              //                   ShareThisRecipeBottomSheet(
              //                       context: context,
              //                       image:
              //                       widget.recipeList.coverPhoto.toString(),
              //                       time:
              //                       widget.recipeList.createdAt.toString(),
              //                       slug: widget.recipeList.slug.toString(),
              //                       title: widget.recipeList.name!,
              //                       id: widget.recipeList.id.toString(),
              //                       recipeOrEvent: "recipe");
              //                 }
              //               },
              //               child: Image.asset(ImageConstraint.share,
              //                   width: size.width * 0.07)),
              //         ),
              //       ],
              //     ),
              //     Row(
              //       children: [
              //         /// BooKMark True
              //         StringListConstraint.recipeBookMarkList.every(
              //                 (element) => element.id != widget.recipeList.id)
              //             ? SizedBox.shrink()
              //             : InkWell(
              //           onTap: () {
              //             if (getUserToken() != "") {
              //               recipeRemoveBookMarkBloc.recipeRemoveBookMarkDs(
              //                   url:
              //                   "${widget.recipeList.id}/remove-bookmark");
              //               removeFavouriteListener();
              //             } else {
              //               loginOrSignupBottomSheet(context);
              //             }
              //           },
              //           child: Image.asset(
              //               ImageConstraint.bookmarkAdded,
              //               width: size.width * 0.06),
              //         ),
              //
              //         /// BookMark False
              //         StringListConstraint.recipeBookMarkList.every(
              //                 (element) =>
              //             element.id != widget.recipeList.id) ==
              //             false
              //             ? SizedBox.shrink()
              //             : InkWell(
              //           onTap: () {
              //             if (getUserToken() != "") {
              //               recipeAddBookMarkBloc.recipeAddBookMarkDs(
              //                   url:
              //                   "${widget.recipeList.id}/add-bookmark");
              //               addFavouriteListener();
              //
              //               if (mounted) {
              //                 setState(() {});
              //               }
              //             } else {
              //               loginOrSignupBottomSheet(context);
              //             }
              //           },
              //           child: Image.asset(ImageConstraint.bookmark,
              //               width: size.width * 0.06),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FlutterFeedReaction(
                    reactions: reaction2,
                    dragSpace: size.width * 0.15,
                    containerWidth: size.width * 0.9,
                    onReactionSelected: (val) {
                      if (getUserToken() == "") {
                        loginOrSignupBottomSheet(context);
                      } else {
                        recipeReactionRequest.reaction = val.name;
                        recipeReactionRequest.recipeId =
                            widget.recipeList.id.toString();
                        recipeReactionBloc.recipeReactionDs(
                            recipeReactionRequest: recipeReactionRequest);
                        recipeReactionListener(reaction: val.name);
                      }
                      if (mounted) {
                        setState(() {});
                      }
                    },
                    onPressed: () {
                      if (getUserToken() == "") {
                        loginOrSignupBottomSheet(context);
                      } else {
                        recipeReactionRequest.reaction = "LoveLike";
                        recipeReactionRequest.recipeId =
                            widget.recipeList.id.toString();
                        recipeReactionBloc.recipeReactionDs(
                            recipeReactionRequest: recipeReactionRequest);
                        recipeReactionListener(reaction: "LoveLike");
                      }
                    },
                    prefix: SizedBox(
                        //  color: Colors.green,
                        // width: size.width * 0.1,
                        height: size.height * 0.045,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.003,
                              vertical: size.height * 0.007),
                          child: Image.asset(
                            height: size.height * 0.01,
                            widget.recipeList.reaction == null
                                ? ImageConstraint.likeThick
                                : widget.recipeList.reaction == "LoveLike"
                                    ? EmojiWithOutOutline.loveLike
                                    : widget.recipeList.reaction == "Yummy"
                                        ? EmojiWithOutOutline.yummyTaste
                                        : widget.recipeList.reaction == "Chef"
                                            ? EmojiWithOutOutline.chef
                                            : widget.recipeList.reaction ==
                                                    "Drool"
                                                ? EmojiWithOutOutline.drool
                                                : EmojiWithOutOutline.hotSpicy,
                          ),
                        )),
                  ),
                  Row(
                    children: [
                      /// BooKMark True
                      StringListConstraint.recipeBookMarkList.every(
                              (element) => element.id != widget.recipeList.id)
                          ? const SizedBox.shrink()
                          : InkWell(
                              onTap: () {
                                if (getUserToken() != "") {
                                  recipeRemoveBookMarkBloc.recipeRemoveBookMarkDs(
                                      url:
                                          "${widget.recipeList.id}/remove-bookmark");
                                  removeFavouriteListener();
                                } else {
                                  loginOrSignupBottomSheet(context);
                                }
                              },
                              child: Image.asset(ImageConstraint.bookmarkAdded,
                                  width: size.width * 0.06),
                            ),

                      /// BookMark False
                      StringListConstraint.recipeBookMarkList.every((element) =>
                                  element.id != widget.recipeList.id) ==
                              false
                          ? const SizedBox.shrink()
                          : InkWell(
                              onTap: () {
                                if (getUserToken() != "") {
                                  recipeAddBookMarkBloc.recipeAddBookMarkDs(
                                      url:
                                          "${widget.recipeList.id}/add-bookmark");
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
      ),
    );

    //   InkWell(
    //   onTap: () {
    //     AppUtils.instance.pushScreen(
    //         context,
    //         RecipeViewDetailed(
    //           type: widget.recipeList.recipeType.toString(),
    //           recipeName: widget.recipeList.name.toString(),
    //           recipeId: widget.recipeList.id.toString(),
    //         ));
    //   },
    //   child: Container(
    //     // height: widget.size.height * 0.65,
    //     decoration: BoxDecoration(
    //         borderRadius: const BorderRadius.only(
    //             topRight: Radius.circular(10), topLeft: Radius.circular(10)),
    //         gradient: LinearGradient(
    //           begin: Alignment.topCenter,
    //           end: Alignment.bottomCenter,
    //           colors: [AppColors.recipeTopColor, Colors.white],
    //         )),
    //     width: widget.size.width,
    //     child: Padding(
    //       padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.start,
    //         crossAxisAlignment: CrossAxisAlignment.stretch,
    //         children: [
    //           /// Show Profile
    //           ShowProfileWidget(
    //               userImage: widget.recipeList.userImage!.isEmpty
    //                   ? ""
    //                   : widget.recipeList.userImage![0].imagePath.toString(),
    //               name: widget.recipeList.userName.toString(),
    //               time: widget.recipeList.createdAt.toString(),
    //               createdId: widget.recipeList.createdBy!.id.toString(),
    //               creatorName: widget.recipeList.createdBy!.name.toString(),
    //             onTap: (){
    //               AppUtils.instance.pushScreen(context,
    //                   UserProfileView(profileName: widget.recipeList.createdBy!.name.toString(), id: widget.recipeList.createdBy!.id.toString(),value: "Home",));
    //             },),
    //
    //           /// Short Description for Receipe
    //           Padding(
    //             padding: EdgeInsets.only(
    //                 top: size.height * 0.0, bottom:
    //             widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ?
    //             size.height * 0.01 : size.height * 0.0),
    //             child: Text(
    //               capitalizeAllSentence(widget.recipeList.name.toString()),
    //
    //               overflow: TextOverflow.ellipsis,
    //               maxLines: 1,
    //               textAlign: TextAlign.justify,
    //               style: ProfileConstraint.profileRecipeNameTextStyle(size),
    //             ),
    //           ),
    //
    //           /// Short Description for Receipe
    //           widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ? Container() : Padding(
    //             padding: EdgeInsets.only(
    //                 top: size.height * 0.00, bottom: size.height * 0.01),
    //             child: Row(
    //               children: [
    //                 InkWell(
    //                   onTap: widget.onTranslatePress,
    //                   child: Container(
    //                     child: Text(
    //                       "🌐 ${widget.text} ",
    //                       style: TextStyle(
    //                           fontFamily: AppFont.latoSemiBold,
    //                           color: AppColors.primaryColor),
    //                     ),
    //                   ),
    //                 ),
    //                 widget.value == true && widget.index == widget.translateIndex  ?
    //                 SizedBox(
    //                     height: size.height * 0.013,
    //                     width: size.width * 0.03,
    //                     child: CircularProgressIndicator(strokeWidth: 1.5,color: AppColors.primaryColor,))
    //                     : Container(),
    //               ],
    //             ),
    //           ),
    //
    //           /// Recipe Image
    //           ClipRRect(
    //             borderRadius: BorderRadius.circular(15),
    //             child: Stack(
    //               children: [
    //                 ClipRRect(
    //                   borderRadius: BorderRadius.circular(15),
    //                   child: Container(
    //                     width: size.width,
    //                     height: size.height * 0.4,
    //                     child: Stack(
    //                       children: [
    //                         SizedBox(
    //                           width: size.width,
    //                           height: size.height * 0.4,
    //                           child: ViewImage(
    //                             url:
    //                                 "${widget.recipeList.coverPhoto.toString()}",
    //                           ),
    //                         ),
    //                         widget.recipeList.recipeType != "Written"
    //                             ? Center(
    //                                 child: Container(
    //                                   // decoration: BoxDecoration(
    //                                   //     borderRadius: BorderRadius.circular(10),
    //                                   //     color:AppColors.videoIconBackground
    //                                   // ),
    //                                   child: Padding(
    //                                       padding: EdgeInsets.symmetric(
    //                                           horizontal: size.width * 0.01,
    //                                           vertical: size.height * 0.005),
    //                                       child: Image.asset(
    //                                         ImageConstraint.videoIcon,
    //                                         width: size.width * 0.15,
    //                                         color: Colors.white,
    //                                       )),
    //                                 ),
    //                               )
    //                             : Container(),
    //                         Container(
    //                           width: size.width,
    //                           height: size.height * 0.4,
    //                           decoration: BoxDecoration(
    //                               borderRadius: BorderRadius.circular(12),
    //                               gradient: LinearGradient(
    //                                 stops: [0.8, 0.9],
    //                                 begin: Alignment.topCenter,
    //                                 end: Alignment.bottomCenter,
    //                                 colors: [
    //                                   Colors.transparent,
    //                                   Colors.black38
    //                                 ],
    //                               )),
    //                           child: Column(
    //                             mainAxisAlignment: MainAxisAlignment.end,
    //                             crossAxisAlignment: CrossAxisAlignment.start,
    //                             children: [
    //                               Padding(
    //                                 padding: EdgeInsets.only(
    //                                     bottom: size.height * 0.015,
    //                                     left: size.width * 0.02,
    //                                     right: size.width * 0.02),
    //                                 child: Row(
    //                                   mainAxisAlignment:
    //                                       MainAxisAlignment.spaceBetween,
    //                                   children: [
    //                                     Text(
    //                                       widget.recipeList.recipeViewCount == 0
    //                                           ? ""
    //                                           : "${widget.recipeList.recipeViewCount} ${widget.recipeList.recipeViewCount == 1 ? "View" : "Views"}",
    //                                       style: TextStyle(
    //                                           color: Colors.white,
    //                                           fontFamily: AppFont.latoRegular,
    //                                           fontSize: size.width * 0.035),
    //                                     ),
    //                                     Text(
    //                                       "${widget.recipeList.cookingTime} min",
    //                                       style: TextStyle(
    //                                           color: Colors.white,
    //                                           fontFamily: AppFont.latoRegular,
    //                                           fontSize: size.width * 0.035),
    //                                     ),
    //                                   ],
    //                                 ),
    //                               ),
    //                             ],
    //                           ),
    //                         )
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //
    //           /// Recipe Emoji and Made It Text
    //           Padding(
    //             padding: EdgeInsets.symmetric(vertical: size.height * 0.002),
    //             child: SizedBox(
    //               height: size.height * 0.05,
    //               child: Row(
    //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                 crossAxisAlignment: CrossAxisAlignment.center,
    //                 children: [
    //                   Flexible(
    //                     child: Row(
    //                       children: [
    //                         ListView.builder(
    //                             physics: const NeverScrollableScrollPhysics(),
    //                             shrinkWrap: true,
    //                             scrollDirection: Axis.horizontal,
    //                             itemCount:
    //                                 widget.recipeList.reactions!.length < 3
    //                                     ? widget.recipeList.reactions!.length
    //                                     : 3,
    //                             itemBuilder: (context, index) {
    //                               return
    //                                   // widget.recipeList.reactions![index] == "Love-Like" && widget.recipeList.reaction == "Love-Like" ? Container()  : widget.recipeList.reactions![index] == "Yummy" && widget.recipeList.reaction == "Yummy" ? Container() : widget.recipeList.reactions![index] == "Chef" && widget.recipeList.reactions == "Chef" ? Container() : widget.recipeList.reactions![index] == "Drool" && widget.recipeList.reaction == "Drool" ? Container() : widget.recipeList.reactions![index] == "Spicy" && widget.recipeList.reaction == "Spicy" ? Container() :
    //                                   Padding(
    //                                 padding: EdgeInsets.symmetric(
    //                                     horizontal: size.width * 0.003,
    //                                     vertical: size.height * 0.005),
    //                                 child: Image.asset(
    //                                   widget.recipeList.reactions![index] ==
    //                                           "LoveLike"
    //                                       ? EmojiWithOutOutline.loveLike
    //                                       : widget.recipeList
    //                                                   .reactions![index] ==
    //                                               "Yummy"
    //                                           ? EmojiWithOutOutline.yummyTaste
    //                                           : widget.recipeList
    //                                                       .reactions![index] ==
    //                                                   "Chef"
    //                                               ? EmojiWithOutOutline.chef
    //                                               : widget.recipeList
    //                                                               .reactions![
    //                                                           index] ==
    //                                                       "Drool"
    //                                                   ? EmojiWithOutOutline
    //                                                       .drool
    //                                                   : EmojiWithOutOutline
    //                                                       .hotSpicy,
    //                                   width: size.width * 0.08,
    //                                   fit: BoxFit.contain,
    //                                 ),
    //                               );
    //                             }),
    //                         Visibility(
    //                           visible: widget.recipeList.reactions!.length > 3
    //                               ? true
    //                               : false,
    //                           child: Text(
    //                             " + ${widget.recipeList.reactions!.length - 3} ${widget.recipeList.reactions!.length == 4 ? "Other" : "Others"}",
    //                             style: TextStyle(
    //                                 fontSize: size.width * 0.035,
    //                                 fontFamily: AppFont.latoRegular),
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                   // Visibility(
    //                   //   visible: widget.recipeList.iMadeItCount!.toInt() > 0 ? true : false,
    //                   //   child: Text(
    //                   //     "${widget.recipeList.iMadeItCount} Person made It",
    //                   //     style: TextStyle(fontSize: size.width * 0.035),
    //                   //   ),
    //                   // ),
    //                 ],
    //               ),
    //             ),
    //           ),
    //
    //           /// Divider Of Bookmark and Emoji
    //           Padding(
    //             padding: EdgeInsets.only(bottom: size.height * 0.01),
    //             child: Container(
    //               height: size.height * 0.001,
    //               color: Colors.grey,
    //             ),
    //           ),
    //
    //           Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               Row(
    //                 children: [
    //                   FlutterFeedReaction(
    //                     reactions: reaction2,
    //                     dragSpace: size.width * 0.15,
    //                     containerWidth: size.width * 0.9,
    //                     onReactionSelected: (val) {
    //                       if (getUserToken() == "") {
    //                         loginOrSignupBottomSheet(context);
    //                       } else {
    //                         recipeReactionRequest.reaction = val.name;
    //                         recipeReactionRequest.recipeId =
    //                             widget.recipeList.id.toString();
    //                         recipeReactionBloc.recipeReactionDs(
    //                             recipeReactionRequest: recipeReactionRequest);
    //                         recipeReactionListener(reaction: val.name);
    //                       }
    //                       if (mounted) {
    //                         setState(() {});
    //                       }
    //                     },
    //                     onPressed: () {
    //                       if (getUserToken() == "") {
    //                         loginOrSignupBottomSheet(context);
    //                       } else {
    //                         recipeReactionRequest.reaction = "LoveLike";
    //                         recipeReactionRequest.recipeId =
    //                             widget.recipeList.id.toString();
    //                         recipeReactionBloc.recipeReactionDs(
    //                             recipeReactionRequest: recipeReactionRequest);
    //                         recipeReactionListener(reaction: "LoveLike");
    //                       }
    //                     },
    //                     prefix: Container(
    //                         //  color: Colors.green,
    //                         // width: size.width * 0.1,
    //                         height: size.height * 0.047,
    //                         child: Padding(
    //                           padding: EdgeInsets.symmetric(
    //                               horizontal: size.width * 0.003,
    //                               vertical: size.height * 0.005),
    //                           child: Image.asset(
    //                             width: size.width * 0.08,
    //                             widget.recipeList.reaction == null
    //                                 ? ImageConstraint.likeThick
    //                                 : widget.recipeList.reaction == "LoveLike"
    //                                     ? EmojiWithOutOutline.loveLike
    //                                     : widget.recipeList.reaction == "Yummy"
    //                                         ? EmojiWithOutOutline.yummyTaste
    //                                         : widget.recipeList.reaction ==
    //                                                 "Chef"
    //                                             ? EmojiWithOutOutline.chef
    //                                             : widget.recipeList.reaction ==
    //                                                     "Drool"
    //                                                 ? EmojiWithOutOutline.drool
    //                                                 : EmojiWithOutOutline
    //                                                     .hotSpicy,
    //                           ),
    //                         )),
    //                   ),
    //
    //                   // InkWell(
    //                   //     onTap: widget.onTapLike,
    //                   //     child: Image.asset(ImageConstraint.like,)),
    //                   Padding(
    //                     padding:
    //                         EdgeInsets.symmetric(horizontal: size.width * 0.02),
    //                     child: InkWell(
    //                         onTap: () async {
    //                           if (getUserToken() == "") {
    //                             loginOrSignupBottomSheet(context);
    //                           } else {
    //                             ShareThisRecipeBottomSheet(
    //                                 context: context,
    //                                 image:
    //                                     widget.recipeList.coverPhoto.toString(),
    //                                 time:
    //                                     widget.recipeList.createdAt.toString(),
    //                                 slug: widget.recipeList.slug.toString(),
    //                                 title: widget.recipeList.name!,
    //                                 id: widget.recipeList.id.toString(),
    //                                 recipeOrEvent: "recipe");
    //                           }
    //                         },
    //                         child: Image.asset(ImageConstraint.share,
    //                             width: size.width * 0.07)),
    //                   ),
    //                 ],
    //               ),
    //               Container(
    //                 child: Row(
    //                   children: [
    //                     /// BooKMark True
    //                     StringListConstraint.recipeBookMarkList.every(
    //                             (element) => element.id != widget.recipeList.id)
    //                         ? SizedBox.shrink()
    //                         : InkWell(
    //                             onTap: () {
    //                               if (getUserToken() != "") {
    //                                 recipeRemoveBookMarkBloc.recipeRemoveBookMarkDs(
    //                                     url:
    //                                         "${widget.recipeList.id}/remove-bookmark");
    //                                 removeFavouriteListener();
    //                               } else {
    //                                 loginOrSignupBottomSheet(context);
    //                               }
    //                             },
    //                             child: Image.asset(
    //                                 ImageConstraint.bookmarkAdded,
    //                                 width: size.width * 0.06),
    //                           ),
    //
    //                     /// BookMark False
    //                     StringListConstraint.recipeBookMarkList.every(
    //                                 (element) =>
    //                                     element.id != widget.recipeList.id) ==
    //                             false
    //                         ? SizedBox.shrink()
    //                         : InkWell(
    //                             onTap: () {
    //                               if (getUserToken() != "") {
    //                                 recipeAddBookMarkBloc.recipeAddBookMarkDs(
    //                                     url:
    //                                         "${widget.recipeList.id}/add-bookmark");
    //                                 addFavouriteListener();
    //
    //                                 if (mounted) {
    //                                   setState(() {});
    //                                 }
    //                               } else {
    //                                 loginOrSignupBottomSheet(context);
    //                               }
    //                             },
    //                             child: Image.asset(ImageConstraint.bookmark,
    //                                 width: size.width * 0.06),
    //                           ),
    //                   ],
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}
