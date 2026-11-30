import 'package:animations/animations.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feed_reaction/widgets/emoji_reaction.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Following%20Page/model/bloc/follow_add_bloc.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/follow_request.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Screen/Home_screen/Helper/reaction_data.dart';
import 'package:foodism/Screen/Home_screen/Helper/showProfileWidget.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/bloc/recipe_reaction_bloc.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_bookmark.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_detailed_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_request.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Share%20this%20recipe/share_this_recipe.dart';
import 'package:provider/provider.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/tab_controller.dart';
import '../Recipes/model/bloc/recipe_addbookmark_bloc.dart';
import '../Recipes/model/bloc/recipe_removebookmark_bloc.dart';
import 'inkwell.dart';
import 'open_container.dart';

class RecipeImage extends StatefulWidget {
  const RecipeImage(
      {Key? key,
      required this.size,
      required this.recipeList,
      required this.image,
      required this.onChanged,
      required this.text})
      : super(key: key);

  final Size size;
  final RecipeDetailed recipeList;
  final String image;
  final GestureTapCallback onChanged;
  final String text;

  // final List<Reaction<String>> reactions;

  @override
  State<RecipeImage> createState() => _RecipeImageState();
}

class _RecipeImageState extends State<RecipeImage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  bool showEmoji = false;
  int? blockUser, reportUser;
  String? _selectedReaction;

  FollowRequest followRequest = FollowRequest();
  FollowBloc followAddBloc = FollowBloc();

  RecipeAddBookMarkBloc recipeAddBookMarkBloc = RecipeAddBookMarkBloc();
  RecipeRemoveBookMarkBloc recipeRemoveBookMarkBloc =
      RecipeRemoveBookMarkBloc();
  RecipeReactionRequest recipeReactionRequest = RecipeReactionRequest();
  RecipeReactionBloc recipeReactionBloc = RecipeReactionBloc();
  RecipeBookMarkResponse recipeBookMarkResponse = RecipeBookMarkResponse();

  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  int i = 0;

  recipeReactionListener({required String reaction}) {
    recipeReactionBloc.bookMarkState.listen((value) {
      if (value.isCompleted()) {
        widget.recipeList.recipeReaction =
            RecipeReaction(reaction: reaction, recipeId: widget.recipeList.id);
        Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
            .changeRecipeTreatValue(RecipeTreatModel(
                id: widget.recipeList.id,
                reaction: reaction,
                count: widget.recipeList.userView));
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.recipeList.recipeReaction != null) {
      while (i < widget.recipeList.reaction!.length) {
        print(i);
        if (widget.recipeList.reaction![i] ==
            widget.recipeList.recipeReaction!.reaction) {
          widget.recipeList.reaction!.removeAt(i);
          break;
        } else {
          i++;
        }
      }
    }
  }

  ///Recipe Add To favourites
  addFavouriteListener() {
    recipeAddBookMarkBloc.bookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          if (mounted) {
            StringListConstraint.recipeBookMarkList.add(RecipeBookMarks(
                id: widget.recipeList.id,
                name: widget.recipeList.name,
                image: widget.recipeList.coverPhoto,
                recipeType: widget.recipeList.recipeType,
                slug: widget.recipeList.slug));
            setState(() {});
          }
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
    return Container(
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
              /// show Profile Widget
              OpenContainerWrapper(
                path: "Profile",
                transitionType: _transitionType,
                closedBuilder: (BuildContext _, VoidCallback openContainer) {
                  return ShowProfileWidget(
                    openContainer: openContainer,
                    userImage:
                        "${StringConstraint.s3ProfileURL}/${widget.image}",
                    name: widget.recipeList.createdBy!.name.toString(),
                    time: widget.recipeList.createdAt.toString(),
                    createdId: widget.recipeList.createdBy!.id.toString(),
                    creatorName: widget.recipeList.createdBy!.name.toString(),
                  );
                },
                profileId: widget.recipeList.createdBy!.id.toString(),
                profileName: widget.recipeList.createdBy!.name.toString(),
                type: "Home",
                onClosed: _showMarkedAsDoneSnackbar,
              ),

              /// Short Description for Receipe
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
                      child: AutoSizeText(
                        capitalizeAllSentence(
                          widget.recipeList.name!,
                        ),
                        minFontSize: 14,
                        // stepGranularity: 0.1,
                        overflow: TextOverflow.ellipsis,
                        maxLines: widget.recipeList.language == null ||
                                widget.recipeList.language == "English" ||
                                widget.recipeList.language == "ENG"
                            ? 1
                            : 2,
                        style:
                            ProfileConstraint.profileRecipeNameTextStyle(size),
                      ),
                    ),
                    widget.recipeList.language == null ||
                            widget.recipeList.language == "English" ||
                            widget.recipeList.language == "ENG"
                        ? Container()
                        :
                    InkWell(
                            onTap: widget.onChanged,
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
                                ),
                              ),
                            )),
                  ],
                ),
              ),

              // /// Short Description for Receipe
              // widget.recipeList.language == null || widget.recipeList.language == "English" ||widget.recipeList.language == "ENG" ? Container() :  Padding(
              //   padding: EdgeInsets.only(
              //       top: size.height * 0.00, bottom: size.height * 0.01),
              //   child: InkWell(
              //     onTap: widget.onChanged,
              //     child: Container(
              //       child: Text("🌐 ${widget.text}",style: TextStyle(fontFamily: AppFont.latoSemiBold,color: AppColors.primaryColor),),
              //     ),
              //   ),
              // ),

              /// Recipe Image
              /// Recipe Image
              Stack(
                children: [
                  OpenContainerWrapper(
                    path: "ViewImage",
                    transitionType: _transitionType,
                    closedBuilder:
                        (BuildContext _, VoidCallback openContainer) {
                      return InkWellOverlay(
                          openContainer: openContainer,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Container(
                              width: size.width,
                              height: size.height * 0.3,
                              child: Stack(
                                children: [
                                  SizedBox(
                                    width: size.width,
                                    height: size.height * 0.3,
                                    child: ViewImage(
                                      url:
                                          "${widget.recipeList.coverPhoto.toString()}",
                                    ),
                                  ),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              top: size.height * 0.005,
                                              right: size.width * 0.008),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  if (getUserToken() == "") {
                                                    loginOrSignupBottomSheet(
                                                        context);
                                                  } else {
                                                    ShareThisRecipeBottomSheet(
                                                        context: context,
                                                        image: widget.recipeList
                                                            .coverPhoto
                                                            .toString(),
                                                        time: widget.recipeList
                                                            .createdAt
                                                            .toString(),
                                                        slug: widget
                                                            .recipeList.slug
                                                            .toString(),
                                                        title: widget
                                                            .recipeList.name!,
                                                        id: widget.recipeList.id
                                                            .toString(),
                                                        recipeOrEvent:
                                                            "recipe");
                                                  }
                                                },
                                                child: ClipOval(
                                                  clipBehavior: Clip
                                                      .antiAliasWithSaveLayer,
                                                  child: Container(
                                                    color: Colors.white60,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(5.0),
                                                      child: Image.asset(
                                                        ImageConstraint
                                                            .shareCopy,
                                                        height:
                                                            size.height * 0.025,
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
                                                "${widget.recipeList.userView!.toInt() != 0 ? "${widget.recipeList.userView} ${widget.recipeList.userView == 1 ? "View" : "Views"}" : ""}",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily:
                                                        AppFont.latoRegular,
                                                    fontSize:
                                                        size.width * 0.035),
                                              ),
                                              Text(
                                                "${widget.recipeList.cookingTime!.restingTime!.toInt() + widget.recipeList.cookingTime!.bakingTime!.toInt() + widget.recipeList.cookingTime!.cookingTime!.toInt() + widget.recipeList.cookingTime!.preparationTime!.toInt()} min",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily:
                                                        AppFont.latoRegular,
                                                    fontSize:
                                                        size.width * 0.035),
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
                          ));
                    },
                    recipeName: widget.recipeList.name.toString(),
                    coverPhoto: widget.recipeList.coverPhoto.toString(),
                    onClosed: _showMarkedAsDoneSnackbar,
                  ),
                ],
              ),

              /// Recipe Emoji
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.002),
                child: widget.recipeList.reaction!.isEmpty
                    ? Container()
                    : SizedBox(
                        height: size.height * 0.045,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                ListView.builder(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    // itemCount: 3,
                                    itemCount:
                                        widget.recipeList.reaction!.length < 3
                                            ? widget.recipeList.reaction!.length
                                            : 3,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.003,
                                            vertical: size.height * 0.007),
                                        child: Image.asset(
                                          widget.recipeList.reaction![index] ==
                                                  "LoveLike"
                                              ? EmojiWithOutOutline.loveLike
                                              : widget.recipeList
                                                          .reaction![index] ==
                                                      "Yummy"
                                                  ? EmojiWithOutOutline
                                                      .yummyTaste
                                                  : widget.recipeList.reaction![
                                                              index] ==
                                                          "Chef"
                                                      ? EmojiWithOutOutline.chef
                                                      : widget.recipeList
                                                                      .reaction![
                                                                  index] ==
                                                              "Drool"
                                                          ? EmojiWithOutOutline
                                                              .drool
                                                          : EmojiWithOutOutline
                                                              .hotSpicy,
                                          height: size.height * 0.01,
                                          fit: BoxFit.contain,
                                          // fit: BoxFit.cover,
                                        ),
                                      );
                                    }),
                                Visibility(
                                  visible:
                                      widget.recipeList.reaction!.length > 3
                                          ? true
                                          : false,
                                  child: Text(
                                    " + ${widget.recipeList.reaction!.length - 3} ${widget.recipeList.reaction!.length == 4 ? "Other" : "Others"}",
                                    style: TextStyle(
                                        fontSize: size.width * 0.035,
                                        fontFamily: AppFont.latoRegular),
                                  ),
                                ),
                              ],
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
                      // setState((){
                      //     emojiList.insert(0,EmojiWithOutOutline.loveLike);
                      // });
                    },
                    prefix: Container(
                      // width: size.width * 0.1,
                      height: size.height * 0.045,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.003,
                            vertical: size.height * 0.007),
                        child: Image.asset(
                          height: size.height * 0.01,
                          widget.recipeList.recipeReaction == null
                              ? ImageConstraint.likeThick
                              : widget.recipeList.recipeReaction!.reaction ==
                                      "LoveLike"
                                  ? EmojiWithOutOutline.loveLike
                                  : widget.recipeList.recipeReaction!
                                              .reaction ==
                                          "Yummy"
                                      ? EmojiWithOutOutline.yummyTaste
                                      : widget.recipeList.recipeReaction!
                                                  .reaction ==
                                              "Chef"
                                          ? EmojiWithOutOutline.chef
                                          : widget.recipeList.recipeReaction!
                                                      .reaction ==
                                                  "Drool"
                                              ? EmojiWithOutOutline.drool
                                              : EmojiWithOutOutline.hotSpicy,
                        ),
                      ),
                    ),
                  ),
                  // InkWell(
                  //     onTap: widget.onTapLike,
                  //     child: Image.asset(ImageConstraint.like,)),
                  Row(
                    children: [
                      /// BooKMark True
                      StringListConstraint.recipeBookMarkList.every(
                              (element) => element.id != widget.recipeList.id)
                          ? SizedBox.shrink()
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
                          ? SizedBox.shrink()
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
        ));
  }
}
