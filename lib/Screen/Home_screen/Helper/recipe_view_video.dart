/// File Name : recipe_view_detailed.dart
/// Created by: Aatman Shah
/// Created Date : 24-AUGUST-2022
/// Purpose : for viewing particular recipe
import 'package:animations/animations.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:better_video_player/better_video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feed_reaction/widgets/emoji_reaction.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Home_screen/Helper/reaction_data.dart';
import 'package:foodism/Screen/Home_screen/Helper/showProfileWidget.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/video_full_screen.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Utils/betterVideoPlayerWidget.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/tab_controller.dart';
import '../../../Utils/video_player_widget.dart';
import '../../Following Page/model/bloc/follow_add_bloc.dart';
import '../../Following Page/model/entity/follow_request.dart';
import '../../Login/login_screen.dart';
import '../../Share this recipe/share_this_recipe.dart';
import '../Events/upcoming_events_view.dart';
import '../Recipes/model/bloc/recipe_addbookmark_bloc.dart';
import '../Recipes/model/bloc/recipe_reaction_bloc.dart';
import '../Recipes/model/bloc/recipe_removebookmark_bloc.dart';
import '../Recipes/model/entity/recipe_bookmark.dart';
import '../Recipes/model/entity/recipe_detailed_response.dart';
import '../Recipes/model/entity/recipe_reaction_request.dart';
import 'open_container.dart';

class RecipeVideo extends StatefulWidget {
  const RecipeVideo(
      {Key? key,
      required this.size,
      required this.recipeList,
      required this.image,
      required this.onChanged,
      required this.text,
      this.url})
      : super(key: key);

  final Size size;
  final RecipeDetailed recipeList;
  final String image;
  final GestureTapCallback onChanged;
  final String text;
  final String? url;

  @override
  State<RecipeVideo> createState() => _RecipeVideoState();
}

class _RecipeVideoState extends State<RecipeVideo> {
  bool showEmoji = false;

  // List<String> emojiList = [
  //   EmojiWithOutOutline.loveLike,
  //   EmojiWithOutOutline.drool,
  //   EmojiWithOutOutline.chef
  // ];
  bool isExpand = false;
  int selectedIndex = 0;
  int? blockUser, reportUser;
  bool _loading = false;
  late final BetterVideoPlayerController controller;

  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  Future<void>? _initializeVideoPlayerFuture;
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;

  FollowRequest followRequest = FollowRequest();
  FollowBloc followAddBloc = FollowBloc();

  RecipeAddBookMarkBloc recipeAddBookMarkBloc = RecipeAddBookMarkBloc();
  RecipeRemoveBookMarkBloc recipeRemoveBookMarkBloc =
      RecipeRemoveBookMarkBloc();
  RecipeReactionRequest recipeReactionRequest = RecipeReactionRequest();
  RecipeReactionBloc recipeReactionBloc = RecipeReactionBloc();
  RecipeBookMarkResponse recipeBookMarkResponse = RecipeBookMarkResponse();
  int i = 0;

  ///Recipe Add To favourites
  addFavouriteListener() {
    recipeAddBookMarkBloc.bookMarkState.listen((value) async {
      if (value.isCompleted()) {
        print("X1");
        if (value.data!.success == true) {
          print("X2");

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
        // if(value.data!.success ==  true)
        // {
        //
        //
        //
        //
        //   if(widget.recipeList.recipeReaction == null || widget.recipeList.reaction!.isEmpty) {
        //     widget.recipeList.recipeReaction = RecipeReaction(reaction: reaction,recipeId:widget.recipeList.id);
        //     widget.recipeList.reaction!.insert(0, reaction);
        //   }
        //   else{
        //     for(int i = 0 ; i< widget.recipeList.reaction!.length ; i++)
        //     {
        //       print("X@");
        //       if(widget.recipeList.reaction![i] == widget.recipeList.recipeReaction!.reaction)
        //       {
        //         print("${widget.recipeList.reaction.toString()}");
        //         widget.recipeList.reaction!.removeAt(i);
        //         print("${widget.recipeList.reaction.toString()}");
        //
        //         widget.recipeList.reaction!.insert(i, reaction);
        //         print("${widget.recipeList.reaction.toString()}");
        //
        //         widget.recipeList.recipeReaction = RecipeReaction(reaction: reaction,recipeId:widget.recipeList.id);
        //       }
        //       setState((){});
        //       return;
        //     }
        //   }
        //   if(mounted)
        //   {
        //     setState((){});
        //   }
        // }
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

  String convertTwo(int value) {
    return value < 10 ? "0$value" : "$value";
  }

  // Widget _controlView(BuildContext context){
  //   final duration = _videoPlayerController!.value.duration.inSeconds ?? 0;
  //   final head =
  // }

  @override
  void dispose() {
    super.dispose();
    controller.pause();
    controller.dispose();
    controller.removeListener(() {});
    _videoPlayerController!.dispose();
  }

  @override
  void initState() {
    super.initState();
    initializePlayer();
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
    _videoPlayerController = VideoPlayerController.network(
      "${StringConstraint.s3PrefixVideoURL}${widget.recipeList.recipeStep!.isEmpty ? "" : widget.recipeList.recipeStep![0].file == "" || widget.recipeList.recipeStep![0].file == null || widget.recipeList.recipeStep![0].file == "null" ? "" : widget.recipeList.recipeStep![0].file![0] == "/" ? widget.recipeList.recipeStep![0].file!.substring(1, widget.recipeList.recipeStep![0].file!.length) : widget.recipeList.recipeStep![0].file!}/index.m3u8",
    );
    _initializeVideoPlayerFuture =
        _videoPlayerController!.initialize().then((value) {
      _videoPlayerController!.play();
      _loading = true;
      _videoPlayerController!.setLooping(false);
      print(
          "Video Aspect Ratio ==>> ${_videoPlayerController!.value.aspectRatio}");
      setState(() {});
    });
  }

  initializePlayer() async {
    controller = BetterVideoPlayerController();
  }

  String _videoDuration(Duration duration) {
    String twoDigit(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigit(duration.inHours);
    final minutes = twoDigit(duration.inMinutes.remainder(60));
    final seconds = twoDigit(duration.inSeconds.remainder(60));

    return [
      if (duration.inHours > 0) hours,
      minutes,
      seconds,
    ].join(':');
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
print("::${widget.recipeList.createdAt.toString()}::");
    return Container(
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10), topLeft: Radius.circular(10)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.recipeTopColor, Colors.white],
            )),
        width: size.width,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    // onTap: (){
                    //     controller.pause();
                    //   AppUtils.instance.pushScreen(context,
                    //       UserProfileView(profileName: widget.recipeList.createdBy!.name.toString(), id: widget.recipeList.createdBy!.id.toString(),value: "Home",));
                    // },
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
                        : InkWell(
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
                                    size: size.width * 0.055,
                                  ),
                                ),
                              ),
                            )),
                  ],
                ),
              ),

              //           ClipRRect(
              //               borderRadius: BorderRadius.circular(10),child :Container(
              // height: size.height * 0.4,
              //           color: Colors.black,
              //           child :YoYoPlayerWidget(videoURL:widget.url.toString() ),),),

              /// Recipe Video
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  color: Colors.black,
                  height: size.height * 0.4,
                  child: AspectRatio(
                    aspectRatio: 16.0 / 9.0,
                    child: Stack(
                      children: [
                        // FutureBuilder(
                        //     future: _initializeVideoPlayerFuture,
                        //     builder: (context, snapshot) {
                        //       if (snapshot.connectionState ==
                        //           ConnectionState.done) {
                        //         return Center(
                        //           child: AspectRatio(
                        //             aspectRatio: _videoPlayerController!
                        //                 .value.aspectRatio,
                        //             child: VideoPlayer(_videoPlayerController!),
                        //           ),
                        //         );
                        //       } else {
                        //         return Center(
                        //           child: ViewImage(
                        //             url:
                        //                 "${widget.recipeList.coverPhoto.toString()}",
                        //           ),
                        //         );
                        //       }
                        //     }),
                        // VideoPlayerWidget(url: widget.recipeList.recipeStep!.isEmpty
                        //     ? ""
                        //     : widget.recipeList.recipeStep![0].file == "" ||
                        //             widget.recipeList.recipeStep![0].file ==
                        //                 null ||
                        //             widget.recipeList.recipeStep![0].file ==
                        //                 "null"
                        //         ? ""
                        //         : widget.recipeList.recipeStep![0]
                        //                     .file![0] ==
                        //                 "/"
                        //             ? widget.recipeList.recipeStep![0].file!
                        //                 .substring(
                        //                     1,
                        //                     widget.recipeList.recipeStep![0]
                        //                         .file!.length)
                        //             : widget
                        //                 .recipeList.recipeStep![0].file!),
                        BetterVideoPlayerWidget(
                            controller: controller,
                            videoURL: widget.recipeList.recipeStep!.isEmpty
                                ? ""
                                : widget.recipeList.recipeStep![0].file == "" ||
                                        widget.recipeList.recipeStep![0].file ==
                                            null ||
                                        widget.recipeList.recipeStep![0].file ==
                                            "null"
                                    ? ""
                                    : widget.recipeList.recipeStep![0]
                                                .file![0] ==
                                            "/"
                                        ? widget.recipeList.recipeStep![0].file!
                                            .substring(
                                                1,
                                                widget.recipeList.recipeStep![0]
                                                    .file!.length)
                                        : widget
                                            .recipeList.recipeStep![0].file!),
                        Padding(
                          padding: EdgeInsets.only(
                              top: size.height * 0.005,
                              right: size.width * 0.008,
                              bottom: size.height * 0.008),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (getUserToken() == "") {
                                        loginOrSignupBottomSheet(context);
                                      } else {
                                        ShareThisRecipeBottomSheet(
                                            context: context,
                                            image: widget.recipeList.coverPhoto
                                                .toString(),
                                            time: widget.recipeList.createdAt
                                                .toString(),
                                            slug: widget.recipeList.slug
                                                .toString(),
                                            title: widget.recipeList.name!,
                                            id: widget.recipeList.id.toString(),
                                            recipeOrEvent: "recipe");
                                      }
                                    },
                                    child: ClipOval(
                                      clipBehavior: Clip.antiAliasWithSaveLayer,
                                      child: Container(
                                        color: Colors.white60,
                                        child: Padding(
                                          padding: EdgeInsets.all(5.0),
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
                              _videoPlayerController!.value.isInitialized
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        ClipOval(
                                          clipBehavior:
                                              Clip.antiAliasWithSaveLayer,
                                          child: Container(
                                            color: Colors.transparent,
                                            child: Padding(
                                              padding: EdgeInsets.all(5.0),
                                              child: Icon(
                                                _loading == false
                                                    ? Icons.play_arrow_sharp
                                                    : Icons.pause,
                                                color: Colors.transparent,
                                                size: size.height * 0.035,
                                              ),
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (_loading == false) {
                                              _videoPlayerController!.play();
                                              _loading = true;
                                            } else {
                                              _videoPlayerController!.pause();
                                              _loading = false;
                                            }
                                            setState(() {});
                                          },
                                          child: ClipOval(
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            child: Container(
                                              color: Colors.white60,
                                              child: Padding(
                                                padding: EdgeInsets.all(5.0),
                                                child: Icon(
                                                  _loading == false
                                                      ? Icons.play_arrow_sharp
                                                      : Icons.pause,
                                                  size: size.height * 0.035,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        LandScapePlayerPage(
                                                            controller:
                                                                _videoPlayerController!)));
                                          },
                                          child: ClipOval(
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            child: Container(
                                              color: Colors.white60,
                                              child: Padding(
                                                padding: EdgeInsets.all(5.0),
                                                child: Icon(
                                                  Icons.fullscreen,
                                                  size: size.height * 0.035,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : Container(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              /// Recipe Emoji and Made It Text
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
                            Flexible(
                              child: Row(
                                children: [
                                  ListView.builder(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      // itemCount: 3,
                                      itemCount:
                                          widget.recipeList.reaction!.length < 3
                                              ? widget
                                                  .recipeList.reaction!.length
                                              : 3,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: size.width * 0.003,
                                              vertical: size.height * 0.007),
                                          child: Image.asset(
                                            widget.recipeList
                                                        .reaction![index] ==
                                                    "LoveLike"
                                                ? EmojiWithOutOutline.loveLike
                                                : widget.recipeList
                                                            .reaction![index] ==
                                                        "Yummy"
                                                    ? EmojiWithOutOutline
                                                        .yummyTaste
                                                    : widget.recipeList
                                                                    .reaction![
                                                                index] ==
                                                            "Chef"
                                                        ? EmojiWithOutOutline
                                                            .chef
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
                  Row(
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
                                  : widget.recipeList.recipeReaction!
                                              .reaction ==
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
                                              : widget
                                                          .recipeList
                                                          .recipeReaction!
                                                          .reaction ==
                                                      "Drool"
                                                  ? EmojiWithOutOutline.drool
                                                  : EmojiWithOutOutline
                                                      .hotSpicy,
                            ),
                          ),
                        ),
                      ),
                      // InkWell(
                      //     onTap: widget.onTapLike,
                      //     child: Image.asset(ImageConstraint.like,)),
                      //                   Padding(
                      //                     padding: EdgeInsets.symmetric(
                      //                         horizontal: size.width * 0.02),
                      //                     child: InkWell(
                      //                         onTap: () {
                      // if(getUserToken() == "")
                      // {
                      // loginOrSignupBottomSheet(context);
                      // }
                      // else {
                      //   ShareThisRecipeBottomSheet(
                      //   context: context,
                      //   image: widget.recipeList.coverPhoto
                      //       .toString(),
                      //   time: widget.recipeList.createdAt
                      //       .toString(),
                      //   slug: widget.recipeList.slug.toString(),
                      //   title: widget.recipeList.name!,
                      //   id: widget.recipeList.id.toString(),
                      //   recipeOrEvent: "recipe");
                      // }
                      //                         },
                      //                         child: Image.asset(ImageConstraint.share,
                      //                             width: size.width * 0.07)),
                      //                   ),
                    ],
                  ),
                  Container(
                    child: Row(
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
                                child: Image.asset(
                                    ImageConstraint.bookmarkAdded,
                                    width: size.width * 0.06),
                              ),

                        /// BookMark False
                        StringListConstraint.recipeBookMarkList.every(
                                    (element) =>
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
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}
