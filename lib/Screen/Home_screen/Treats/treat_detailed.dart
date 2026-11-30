import 'package:animations/animations.dart';
import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_details/device_details.dart';
import 'package:flutter_feed_reaction/widgets/emoji_reaction.dart';
import 'package:foodism/Screen/Home_screen/Helper/reaction_data.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/appbar_global.dart';
import '../../../Utils/betterVideoPlayerWidget.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/no_data_found.dart';
import '../../../Utils/tab_controller.dart';
import '../../Login/login_screen.dart';
import '../Helper/inkwell.dart';
import '../Helper/open_container.dart';
import '../Helper/showProfileWidget.dart';
import '../Recipes/model/entity/recipe_bookmark.dart';
import 'model/bloc/treat_add_bookmark_bloc.dart';
import 'model/bloc/treat_add_reaction_bloc.dart';
import 'model/bloc/treat_remove_bookmark_bloc.dart';
import 'model/bloc/treat_single_bloc.dart';
import 'model/bloc/treat_view_count_bloc.dart';
import 'model/entity/treat_add_reaction_request.dart';
import 'model/entity/treat_add_reaction_response.dart';
import 'model/entity/treat_single_response.dart';
import 'model/entity/treat_view_count_request.dart';
import 'model/state/treat_single_state.dart';

class TreatDetailed extends StatefulWidget {
  const TreatDetailed(
      {Key? key, required this.treatId, required this.treatName})
      : super(key: key);
  final String treatId;
  final String treatName;

  @override
  State<TreatDetailed> createState() => _TreatDetailedState();
}

class _TreatDetailedState extends State<TreatDetailed> {
  late final BetterVideoPlayerController controller;
  TreatSingleBloc treatSingleBloc = TreatSingleBloc();
  TreatData treatData = TreatData();
  TreatBookMarkAddBloc treatBookMarkAddBloc = TreatBookMarkAddBloc();
  TreatBookMarkRemoveBloc treatBookMarkRemoveBloc = TreatBookMarkRemoveBloc();
  TreatViewCountBloc treatViewCountBloc = TreatViewCountBloc();
  TreatAddCountRequest treatAddCountRequest = TreatAddCountRequest();
  final int _durationValue = 6;
  final ContainerTransitionType _transitionType = ContainerTransitionType.fade;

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

  ///Recipe Add To favourites
  treatCountAdd() {
    treatViewCountBloc.treatAddCountState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          treatData.treatViewCount = value.data!.count;
          Provider.of<RecipeTreatChangeNotifier>(context,listen: false).changeRecipeTreatValue(RecipeTreatModel(id:treatData.id,reaction: treatData.treatReaction == null ? null : treatData.treatReaction!.reaction ,count: value.data!.count));
          if (mounted) {
            setState(() {});
          }
        } else {}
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
                  id: treatData.id,
                  name: treatData.title,
                  image: treatData.coverPhoto,
                  treatType: treatData.treatType),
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
            if (StringListConstraint.treatBookMarkList[i].id == treatData.id) {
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
    getData();
    treatCountAdd();
    Provider.of<RecipeTreatChangeNotifier>(context,listen: false).recipeTreat = RecipeTreatModel();
    super.initState();
  }

  @override
  void dispose() {
    controller.pause();
    controller.dispose();
    super.dispose();
  }

  getData() {
    treatSingleBloc.treatListDs(id: widget.treatId);
    vlogListBlocListen();
  }

  treatReactionListener({required String reaction}) {
    print("Reaction :-     $reaction");
    treatAddReactionBloc.treatAddReactionState.listen((value) {
      if (value.isCompleted()) {
        treatData.treatReaction =
            TreatReaction(reaction: reaction, treatId: treatData.id);
        Provider.of<RecipeTreatChangeNotifier>(context,listen: false).changeRecipeTreatValue(RecipeTreatModel(id:treatData.id,reaction: reaction ,count: treatData.treatViewCount));
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// treat listener
  vlogListBlocListen() {
    treatSingleBloc.treatState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          treatData = value.data!.data!;
          if (treatData.treatReaction != null) {
            while (i < treatData.reaction!.length) {
              print(i);
              if (treatData.reaction![i] == treatData.treatReaction!.reaction) {
                treatData.reaction!.removeAt(i);
                break;
              } else {
                i++;
              }
            }
          }
          setState(() {});
          _countTime();
          initializePlayer();
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  void _countTime() async {
    await Future.delayed(
      Duration(seconds: _durationValue),
    );
    var _ipAddress = await DeviceDetails.ipAddress;
    treatAddCountRequest.treatId = treatData.id.toString();
    treatAddCountRequest.userId = getUserId() == "" ? "0" : getUserId();
    treatAddCountRequest.userIp = _ipAddress.toString();
    print(treatAddCountRequest.toJson());
    treatViewCountBloc.treatViewCountDS(
        treatAddCountRequest: treatAddCountRequest);
  }

  initializePlayer() async {
    controller = BetterVideoPlayerController();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        appBar: buildAppBar(
            name: widget.treatName.toString(),
            context: context,
            size: size,
            backGroundColor: AppColors.scaffoldBackGroundColor,
            textColor: AppColors.appBarBlackText),
        // appBar: AppBarShow.appBarShow(color: Colors.white),
        // backgroundColor: AppColors.scaffoldBackGroundColor,
        body: _treat_Detailed(size));
  }

  /// Show Recipe
  Widget _treat_Detailed(Size size) => StreamBuilder<TreatSingleState>(
      stream: treatSingleBloc.treatState,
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
          return treat_Detailed(size: size);
        }
        if (snapshot.data?.isError() ?? false) {
          return treat_Detailed(size: size);
        }
        return treat_Detailed(size: size);
      });

  Widget treat_Detailed({required Size size}) {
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
      child: treatData.id == null
          ? NoDataFound(size: size)
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                    left: size.width * 0.04,
                    right: size.width * 0.04,
                    bottom: size.height * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// show Profile Widget

                    OpenContainerWrapper(
                      path: "Profile",
                      transitionType: _transitionType,
                      closedBuilder:
                          (BuildContext _, VoidCallback openContainer) {
                        return InkWellOverlay(
                            openContainer: openContainer,
                            child: ShowProfileWidget(
                              userImage:
                                  "${StringConstraint.s3ProfileURL}/${treatData.createdBy!.images!.isEmpty ? "" : treatData.createdBy!.images![0].imagePath.toString()}",
                              name: treatData.createdBy!.name.toString(),
                              time: treatData.createdAt.toString(),
                              createdId: treatData.createdBy!.id.toString(),
                              creatorName: treatData.createdBy!.name.toString(),
                              // onTap: () {
                              //   controller.pause();
                              //   AppUtils.instance.pushScreen(
                              //       context,
                              //       UserProfileView(
                              //         profileName:
                              //             treatData.createdBy!.name.toString(),
                              //         id: treatData.createdBy!.id.toString(),
                              //         value: "Home",
                              //       ));
                              // },
                            ));
                      },
                      profileId: treatData.createdBy!.id.toString(),
                      profileName: treatData.createdBy!.name.toString(),
                      //type: "Home",
                      onClosed: _showMarkedAsDoneSnackbar,
                    ),

                    ///Treat Title
                    Padding(
                      padding: EdgeInsets.only(bottom: size.height * 0.01),
                      child: Text(
                        capitalizeAllSentence(
                          treatData.title!.toString(),
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        textAlign: TextAlign.justify,
                        style:
                            ProfileConstraint.profileRecipeNameTextStyle(size),
                      ),
                    ),

                    /// Recipe Video
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        height: size.height * 0.4,
                        child: AspectRatio(
                          aspectRatio: 16.0 / 9.0,
                          child: Stack(
                            children: [
                              BetterVideoPlayerWidget(
                                  controller: controller,
                                  videoURL: treatData.treatSteps!.isEmpty
                                      ? ""
                                      : treatData.treatSteps![0].file == "" ||
                                              treatData.treatSteps![0].file ==
                                                  null ||
                                              treatData.treatSteps![0].file ==
                                                  "null"
                                          ? ""
                                          : treatData.treatSteps![0].file![0] ==
                                                  "/"
                                              ? treatData.treatSteps![0].file!
                                                  .substring(
                                                      1,
                                                      treatData.treatSteps![0]
                                                          .file!.length)
                                              : treatData.treatSteps![0].file!),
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
                                          StringConstraint.comingSoon
                                              .showToast(context);
                                          // ShareThisRecipeBottomSheet(
                                          //     context: context,
                                          //     image:
                                          //     widget.recipeList.coverPhoto.toString(),
                                          //     time:
                                          //     widget.recipeList.createdAt.toString(),
                                          //     slug: widget.recipeList.slug.toString(),
                                          //     title: widget.recipeList.name!,
                                          //     id: widget.recipeList.id.toString(),
                                          //     recipeOrEvent: "recipe");
                                        }
                                      },
                                      child: ClipOval(
                                        clipBehavior:
                                            Clip.antiAliasWithSaveLayer,
                                        child: Container(
                                          color: Colors.white60,
                                          child: Padding(
                                            padding: const EdgeInsets.all(5.0),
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
                        ),
                      ),
                    ),

                    /// Recipe Emoji
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.002),
                      child: treatData.reaction!.isEmpty
                          ? Container()
                          : SizedBox(
                              height: size.height * 0.045,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                              treatData.reaction!.length < 3
                                                  ? treatData.reaction!.length
                                                  : 3,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: size.width * 0.008,
                                                  vertical:
                                                      size.height * 0.002),
                                              child: Image.asset(
                                                treatData.reaction![index] ==
                                                        StringConstraint
                                                            .oneThousand
                                                    ? TreatEmoji.oneThousand
                                                    : treatData.reaction![
                                                                index] ==
                                                            StringConstraint
                                                                .amazed
                                                        ? TreatEmoji.amazed
                                                        : treatData.reaction![
                                                                    index] ==
                                                                StringConstraint
                                                                    .loveColor
                                                            ? TreatEmoji
                                                                .loveColor
                                                            : treatData.reaction![
                                                                        index] ==
                                                                    StringConstraint
                                                                        .meh
                                                                ? TreatEmoji.meh
                                                                : TreatEmoji
                                                                    .rock,
                                                height: size.height * 0.01,
                                                fit:BoxFit.fitHeight,
                                                // fit: BoxFit.cover,
                                              ),
                                            );
                                          }),
                                      Visibility(
                                        visible: treatData.reaction!.length > 3
                                            ? true
                                            : false,
                                        child: Text(
                                          " + ${treatData.reaction!.length - 3} ${treatData.reaction!.length == 4 ? "Other" : "Others"}",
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
                          reactions: treatEmoji,
                          dragSpace: size.width * 0.15,
                          containerWidth: size.width * 0.9,
                          onReactionSelected: (val) {
                            if (getUserToken() == "") {
                              loginOrSignupBottomSheet(context);
                            } else {
                              treatReactionRequest.reaction = val.name;
                              treatReactionRequest.treatId =
                                  treatData.id.toString();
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
                                  treatData.id.toString();
                              treatAddReactionBloc.treatAddReactionDS(
                                  treatReactionRequest: treatReactionRequest);
                              treatReactionListener(
                                  reaction: StringConstraint.loveColor);
                            }
                            // setState((){
                            //     emojiList.insert(0,EmojiWithOutOutline.loveLike);
                            // });
                          },
                          prefix: SizedBox(
                            // width: size.width * 0.1,
                            height: size.height * 0.045,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.008,
                                  vertical: size.height * 0.002),
                              child: Image.asset(
                                treatData.treatReaction == null
                                    ? TreatEmoji.loveLine
                                    : treatData.treatReaction!.reaction ==
                                            StringConstraint.oneThousand
                                        ? TreatEmoji.oneThousand
                                        : treatData.treatReaction!.reaction ==
                                                StringConstraint.amazed
                                            ? TreatEmoji.amazed
                                            : treatData.treatReaction!
                                                        .reaction ==
                                                    StringConstraint.loveColor
                                                ? TreatEmoji.loveColor
                                                : treatData.treatReaction!
                                                            .reaction ==
                                                        StringConstraint.meh
                                                    ? TreatEmoji.meh
                                                    : TreatEmoji.rock,
                                height: size.height * 0.01,
                                fit:BoxFit.fitHeight,
                              ),
                            ),
                          ),
                        ),
                        // InkWell(
                        //     onTap: widget.onTapLike,
                        //     child: Image.asset(ImageConstraint.like,)),
                        Row(
                          children: [
                            /// BookMark
                            StringListConstraint.treatBookMarkList.every(
                                    (element) => element.id != treatData.id)
                                ? const SizedBox.shrink()
                                : InkWell(
                                    onTap: () {
                                      if (getUserToken() != "") {
                                        treatBookMarkRemoveBloc
                                            .recipeRemoveBookMarkDs(
                                                url: "${treatData.id}");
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
                                            element.id != treatData.id) ==
                                    false
                                ? const SizedBox.shrink()
                                : InkWell(
                                    onTap: () {
                                      if (getUserToken() != "") {
                                        treatBookMarkAddBloc
                                            .recipeAddBookMarkDs(
                                                url: "${treatData.id}");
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

                    ///Treat Category
                    Padding(
                      padding: EdgeInsets.only(top: size.height * 0.01),
                      child: Text(
                        StringConstraint.treatCategory,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                    ),

                    Text(
                      treatData.treatCategory.toString(),
                      style: ComponentConstraint.subHeaderTextStyle(size),
                    ),

                    ///Treat Location
                    treatData.location == ""
                        ? Container()
                        : Padding(
                            padding: EdgeInsets.only(top: size.height * 0.015),
                            child: Text(
                              StringConstraint.treatLocation,
                              style: ComponentConstraint.headerTextStyle(size),
                            ),
                          ),

                    treatData.location == ""
                        ? Container()
                        : Text(
                            treatData.location.toString(),
                            style: ComponentConstraint.subHeaderTextStyle(size),
                          ),

                    ///Treat Description
                    Padding(
                      padding: EdgeInsets.only(top: size.height * 0.015),
                      child: Text(
                        StringConstraint.treatDescription,
                        style: ComponentConstraint.headerTextStyle(size),
                      ),
                    ),

                    ReadMoreText(
                      treatData.treatSteps!.isEmpty
                          ? ""
                          : treatData.treatSteps![0].description.toString(),
                      textAlign: TextAlign.justify,
                      style: ComponentConstraint.subHeaderTextStyle(size),
                      trimLines: 4,
                      colorClickableText: AppColors.appRedColor,
                      trimMode: TrimMode.Line,
                      trimCollapsedText: 'Show more',
                      trimExpandedText: ' Show less',
                      moreStyle: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
