/// File Name : recipe_view_detailed.dart
/// Created by: Devarshi Shah
/// Created Date : 06-SEPT-2022
/// Purpose : for viewing particular recipe
import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_details/device_details.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Screen/Home_screen/Helper/recipe_Image.dart';
import 'package:foodism/Screen/Home_screen/Helper/recipe_view_video.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/bloc/recipe_detailed_bloc.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_count_add_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_detailed_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_detailed_state.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/getDishType.dart';
import 'package:foodism/Utils/get_cuisine_Type.dart';
import 'package:foodism/Utils/get_dietCategory.dart';
import 'package:foodism/Utils/get_unit_type.dart';
import 'package:foodism/Utils/loginOrSignup.dart';
import 'package:foodism/Utils/translate_data.dart';
import 'package:provider/provider.dart';
import 'package:translator/translator.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/animationBottomController.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/serving_type_name.dart';
import '../../../Utils/show_host_event_bottom_sheet.dart';
import '../../../Utils/tab_controller.dart';
import '../../../Utils/video_player_widget.dart';
import '../../../Utils/yoyo_player_widget.dart';
import '../Recipes/model/bloc/recipe_count_add_bloc.dart';
import 'brandDetailView.dart';
import 'inkwell.dart';
import 'open_container.dart';

class RecipeViewDetailed extends StatefulWidget {
  const RecipeViewDetailed(
      {Key? key,
      required this.type,
      required this.recipeName,
      required this.recipeId,
      this.url})
      : super(key: key);

  final String type;
  final String recipeName;
  final String recipeId;
  final String? url;

  @override
  State<RecipeViewDetailed> createState() => _RecipeViewDetailedState();
}

class _RecipeViewDetailedState extends State<RecipeViewDetailed> {
  bool showEmoji = false;
  bool isExpand = false;
  int selectedIndex = 0;
  final int _durationValue = 6;
  int? blockUser, reportUser;
  bool translatedData = false;
  bool startTranslate = false;

  RecipeDetailedResponse recipeDetailedResponse = RecipeDetailedResponse();
  final RecipeDetailedBloc recipeDetailedBloc = RecipeDetailedBloc();
  RecipeAddCountBloc recipeAddCountBloc = RecipeAddCountBloc();
  RecipeAddCountRequest recipeAddCountRequest = RecipeAddCountRequest();
  final translator = GoogleTranslator();

  ///Recipe Add To favourites
  recipeCountAdd() {
    recipeAddCountBloc.bookMarkState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          recipeDetailedResponse.data!.userView = value.data!.count;
          if (mounted) {
            Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
                .changeRecipeTreatValue(RecipeTreatModel(
                    id: recipeDetailedResponse.data!.id,
                    reaction: recipeDetailedResponse.data!.recipeReaction ==
                            null
                        ? null
                        : recipeDetailedResponse.data!.recipeReaction!.reaction,
                    count: value.data!.count));
            setState(() {});
          }
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    recipeDetailedBloc.recipeDetailedDs(url: widget.recipeId);
    Provider.of<RecipeTreatChangeNotifier>(context, listen: false).recipeTreat = RecipeTreatModel();
    showDetailedListener();
    recipeCountAdd();
  }

  ///Recipe Add To favourites
  showDetailedListener() {
    recipeDetailedBloc.detailedState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          recipeDetailedResponse = value.data!;
          startTranslate = false;

          // if (getUserToken() != "") {
          _countTime();
          // }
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

  void _countTime() async {
    await Future.delayed(
      Duration(seconds: _durationValue),
    );
    var _ipAddress = await DeviceDetails.ipAddress;
    print("::::${_ipAddress.toString()}:::::");
    recipeAddCountRequest.recipeId = recipeDetailedResponse.data!.id.toString();
    recipeAddCountRequest.userId = getUserId() == "" ? "0" : getUserId();
    recipeAddCountRequest.userIp = _ipAddress.toString();
    print(recipeAddCountRequest.toJson());
    recipeAddCountBloc.recipeAddBookMarkDs(
        recipeAddCountRequest: recipeAddCountRequest);
  }

  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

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
    return Scaffold(
      extendBody: true,
      appBar: buildAppBar(
          name: widget.recipeName,
          context: context,
          size: size,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      // appBar: AppBarShow.appBarShow(color: Colors.white),
      // backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
        decoration: ComponentConstraint.whiteDecoration,
        child: Stack(
          children: [
            SingleChildScrollView(
                child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // widget.type == "Written" ? Container() :  ClipRRect(
                  //   borderRadius: BorderRadius.circular(10),child :Container(
                  //   height: size.height * 0.4,
                  //   color: Colors.black,
                  //   child : const VideoPlayerWidget(url: "users/6247/recipes/videos/food_1676886662695405.mp4"),),),
                  _showRecipe(size),
                ],
              ),
            )),
            translatedData == true
                ? Container(
                    height: size.height,
                    width: size.width,
                    color: Colors.black26,
                    child: Center(
                      child: CustomLoader(size: size.width * 0.2),
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            showHostEventBottomSheet(context);
          },
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
          AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }

  /// Show Recipe
  Widget _showRecipe(Size size) => StreamBuilder<RecipeDetailedState>(
      stream: recipeDetailedBloc.detailedState,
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
          return showRecipe(size: size);
        }
        if (snapshot.data?.isError() ?? false) {
          return showRecipe(size: size);
        }
        return showRecipe(size: size);
      });

  Widget showRecipe({required Size size}) {
    if (recipeDetailedResponse.success == true) {
      return Padding(
        padding: EdgeInsets.only(bottom: size.height * 0.12),
        child: Column(
          children: [
            // widget.type == "Written" ? Container() :  ClipRRect(
            //   borderRadius: BorderRadius.circular(10),child :Container(
            //   height: size.height * 0.4,
            //   color: Colors.black,
            //   child :YoYoPlayerWidget(videoURL:widget.url.toString() ),),),

            widget.type == "Written"
                ? RecipeImage(
                    size: size,
                    recipeList: recipeDetailedResponse.data!,
                    text:
                        "${startTranslate == true ? "See Original" : "Translate"}",
                    image:
                        recipeDetailedResponse.data!.createdBy!.images!.isEmpty
                            ? ""
                            : recipeDetailedResponse
                                .data!.createdBy!.images![0].imagePath
                                .toString(),
                    onChanged: () {
                      if (startTranslate == false) {
                        if (getUserToken() != "") {
                          setState(() {
                            translatedData = true;
                          });
                          translateFunction();
                        } else {
                          loginOrSignupBottomSheet(context);
                        }
                      } else {
                        recipeDetailedBloc.recipeDetailedDs(
                            url: widget.recipeId);
                      }
                    },
                    // recipeList: widget.recipeModel,
                  )
                : RecipeVideo(
                    size: size,
                    url: widget.url,
                    recipeList: recipeDetailedResponse.data!,
                    text:
                        "${startTranslate == true ? "See Original" : "Translate"}",
                    image:
                        recipeDetailedResponse.data!.createdBy!.images!.isEmpty
                            ? ""
                            : recipeDetailedResponse
                                .data!.createdBy!.images![0].imagePath
                                .toString(),
                    onChanged: () {
                      if (startTranslate == false) {
                        if (getUserToken() != "") {
                          setState(() {
                            translatedData = true;
                          });
                          translateFunction();
                        } else {
                          loginOrSignupBottomSheet(context);
                        }
                      } else {
                        recipeDetailedBloc.recipeDetailedDs(
                            url: widget.recipeId);
                      }
                    },
                  ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  recipeDetailedResponse.data!.description.toString() == "" ||
                          recipeDetailedResponse.data!.description.toString() ==
                              "null"
                      ? SizedBox.shrink()
                      : Padding(
                          padding: EdgeInsets.only(top: size.height * 0.02),
                          child: Text(
                            StringConstraint.recipeDescription,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                        ),

                  recipeDetailedResponse.data!.description.toString() == "" ||
                          recipeDetailedResponse.data!.description.toString() ==
                              "null"
                      ? SizedBox.shrink()
                      : Text(
                          recipeDetailedResponse.data!.description.toString(),
                          style: ComponentConstraint.subHeaderTextStyle(size),
                        ),

                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: size.height * 0.025),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringConstraint.dietCategory,
                              style: ComponentConstraint.headerTextStyle(size),
                            ),
                            Text(
                              "${dietCategory(recipeDetailedResponse.data!.dietCategory!)}",
                              style:
                                  ComponentConstraint.subHeaderTextStyle(size),
                            )
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringConstraint.portionQuantity,
                              style: ComponentConstraint.headerTextStyle(size),
                            ),
                            Text(
                              "${recipeDetailedResponse.data!.portionQty.toString()} ${double.parse(recipeDetailedResponse.data!.portionQty.toString()) <= 1.00 ? servingType(recipeDetailedResponse.data!.portionType!) == "" ? "" : servingType(recipeDetailedResponse.data!.portionType!)[servingType(recipeDetailedResponse.data!.portionType!).toString().length - 1] == "s" ? servingType(recipeDetailedResponse.data!.portionType!).toString().substring(0, servingType(recipeDetailedResponse.data!.portionType!).toString().length - 1) : servingType(recipeDetailedResponse.data!.portionType!).toString() : servingType(recipeDetailedResponse.data!.portionType!).toString()}",
                              style:
                                  ComponentConstraint.subHeaderTextStyle(size),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text(
                    StringConstraint.recipePreparationTime,
                    style: ComponentConstraint.headerTextStyle(size),
                  ),

                  /// Preparation Time(Preparation , Cooking , Baking , Resting)
                  Padding(
                    padding: EdgeInsets.only(bottom: size.height * 0.01),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ///Preparation
                        recipeDetailedResponse
                                    .data!.cookingTime!.preparationTime ==
                                0
                            ? Container()
                            : Column(
                                children: [
                                  Container(
                                    height: size.height * 0.12,
                                    width: size.width * 0.2,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.lightGrey,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                            "${recipeDetailedResponse.data!.cookingTime!.preparationTime}",
                                            style: ComponentConstraint
                                                .cookingTextStyle(size)),
                                        Text(
                                          recipeDetailedResponse
                                                      .data!
                                                      .cookingTime!
                                                      .preparationTime ==
                                                  1
                                              ? StringConstraint.min
                                              : StringConstraint.mins,
                                          style:
                                              ComponentConstraint.minTextStyle(
                                                  size),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    StringConstraint.preparation,
                                    style: ComponentConstraint
                                        .subHeaderBlackTextStyle(size),
                                  ),
                                ],
                              ),

                        /// Cooking
                        recipeDetailedResponse.data!.cookingTime!.cookingTime ==
                                0
                            ? Container()
                            : Padding(
                                padding:
                                    EdgeInsets.only(left: size.width * 0.02),
                                child: Column(
                                  children: [
                                    Container(
                                      height: size.height * 0.12,
                                      width: size.width * 0.2,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.lightGrey,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                              "${recipeDetailedResponse.data!.cookingTime!.cookingTime}",
                                              style: ComponentConstraint
                                                  .cookingTextStyle(size)),
                                          Text(
                                            recipeDetailedResponse
                                                        .data!
                                                        .cookingTime!
                                                        .cookingTime ==
                                                    1
                                                ? StringConstraint.min
                                                : StringConstraint.mins,
                                            style: ComponentConstraint
                                                .minTextStyle(size),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      StringConstraint.cooking,
                                      style: ComponentConstraint
                                          .subHeaderBlackTextStyle(size),
                                    ),
                                  ],
                                ),
                              ),

                        /// Baking
                        recipeDetailedResponse.data!.cookingTime!.bakingTime ==
                                0
                            ? Container()
                            : Padding(
                                padding:
                                    EdgeInsets.only(left: size.width * 0.02),
                                child: Column(
                                  children: [
                                    Container(
                                      height: size.height * 0.12,
                                      width: size.width * 0.2,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.lightGrey,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                              "${recipeDetailedResponse.data!.cookingTime!.bakingTime}",
                                              style: ComponentConstraint
                                                  .cookingTextStyle(size)),
                                          Text(
                                            recipeDetailedResponse
                                                        .data!
                                                        .cookingTime!
                                                        .bakingTime ==
                                                    1
                                                ? StringConstraint.min
                                                : StringConstraint.mins,
                                            style: ComponentConstraint
                                                .minTextStyle(size),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      StringConstraint.baking,
                                      style: ComponentConstraint
                                          .subHeaderBlackTextStyle(size),
                                    ),
                                  ],
                                ),
                              ),

                        /// Resting
                        recipeDetailedResponse.data!.cookingTime!.restingTime ==
                                0
                            ? Container()
                            : Padding(
                                padding:
                                    EdgeInsets.only(left: size.width * 0.02),
                                child: Column(
                                  children: [
                                    Container(
                                      height: size.height * 0.12,
                                      width: size.width * 0.2,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.lightGrey,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                              "${recipeDetailedResponse.data!.cookingTime!.restingTime}",
                                              style: ComponentConstraint
                                                  .cookingTextStyle(size)),
                                          Text(
                                            recipeDetailedResponse
                                                        .data!
                                                        .cookingTime!
                                                        .restingTime ==
                                                    1
                                                ? StringConstraint.min
                                                : StringConstraint.mins,
                                            style: ComponentConstraint
                                                .minTextStyle(size),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      StringConstraint.resting,
                                      style: ComponentConstraint
                                          .subHeaderBlackTextStyle(size),
                                    ),
                                  ],
                                ),
                              ),
                      ],
                    ),
                  ),

                  recipeDetailedResponse.data!.ingredient!.isEmpty
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.only(
                            top: size.height * 0.01,
                          ),
                          child: Text(
                            StringConstraint.ingredients,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                        ),
                  recipeDetailedResponse.data!.ingredient!.isEmpty
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01),
                          child: ListView.builder(
                              padding: const EdgeInsets.all(0),
                              physics: const BouncingScrollPhysics(),
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: recipeDetailedResponse
                                  .data!.ingredient!.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Flexible(
                                    //   child: Text("${translator.translate('${recipeDetailedResponse.data!.ingredient![index].ingredient}').toString()}",
                                    //       style: ComponentConstraint.subHeaderTextStyle(size)),
                                    // ),
                                    Flexible(
                                      child: Text(
                                          "${recipeDetailedResponse.data!.ingredient![index].ingredient}"
                                              .toCapitalized(),
                                          style: ComponentConstraint
                                              .subHeaderTextStyle(size)),
                                    ),
                                    recipeDetailedResponse
                                                .data!.ingredient![index].qty ==
                                            0
                                        ? Container()
                                        : Text(
                                            // "${recipeDetailedResponse.data!.ingredient![index].qty}",
                                            "${recipeDetailedResponse.data!.ingredient![index].qty} ${unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString() == "" ? "" : double.parse(recipeDetailedResponse.data!.ingredient![index].qty.toString()) <= 1.00 ? unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString()[unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString().length - 1] == "s" ? unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString().substring(0, unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString().length - 1) : unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString() : unitType(recipeDetailedResponse.data!.ingredient![index].unitId!).toString()}",
                                            style: ComponentConstraint
                                                .subHeaderTextStyle(size)),
                                  ],
                                );
                              }),
                        ),
                  recipeDetailedResponse.data!.utensil!.isEmpty
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01),
                          child: Text(
                            StringConstraint.utensils,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                        ),

                  Container(
                    width: size.width,
                    child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.start,
                        children: recipeDetailedResponse.data!.utensil!
                            .map(
                              (interest) => Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.01,
                                    vertical: size.height * 0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.05,
                                        vertical: size.height * 0.012),
                                    child: Text(
                                      interest.toString().toCapitalized(),
                                      style: TextStyle(
                                          fontSize: size.width * 0.04,
                                          fontFamily: AppFont.latoRegular),
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList()),
                  ),

                  ///Dish Type
                  StringListConstraint.dishType.every((element) =>
                          element.id != recipeDetailedResponse.data!.dishType)
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.only(top: size.height * 0.01),
                          child: Text(
                            StringConstraint.dishType,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                        ),

                  Container(
                    width: size.width,
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.start,
                      children: [
                        StringListConstraint.dishType.every((element) =>
                                element.id !=
                                recipeDetailedResponse.data!.dishType)
                            ? Container()
                            : Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.01,
                                    vertical: size.height * 0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.05,
                                        vertical: size.height * 0.012),
                                    child: Text(
                                        dishType(recipeDetailedResponse
                                                .data!.dishType!
                                                .toInt())
                                            .toString()
                                            .toCapitalized(),
                                        style: TextStyle(
                                            fontSize: size.width * 0.04,
                                            fontFamily: AppFont.latoRegular)),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),

                  ///Cuisine Type
                  cuisineType(recipeDetailedResponse.data!.cuisineType!.toInt())
                              .toString() ==
                          ""
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.only(top: size.height * 0.01),
                          child: Text(
                            StringConstraint.cuisineType,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                        ),

                  Container(
                    width: size.width,
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.start,
                      children: [
                        cuisineType(recipeDetailedResponse.data!.cuisineType!
                                        .toInt())
                                    .toString() ==
                                ""
                            ? Container()
                            : Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.01,
                                    vertical: size.height * 0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.05,
                                        vertical: size.height * 0.012),
                                    child: Text(
                                        cuisineType(recipeDetailedResponse
                                                .data!.cuisineType!
                                                .toInt())
                                            .toString()
                                            .toCapitalized(),
                                        style: TextStyle(
                                            fontSize: size.width * 0.04,
                                            fontFamily: AppFont.latoRegular)),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),

                  ///Brands
                  recipeDetailedResponse.data!.brands!.isEmpty
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01),
                          child: Text(
                            StringConstraint.brandsForRecipe,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),
                        ),

                  BrandDetailedView(
                    brandController: recipeDetailedResponse.data!.brands,
                  ),

                  widget.type == "Written"
                      ? recipeDetailedResponse.data!.recipeStep!.isEmpty
                          ? Container()
                          : Padding(
                              padding: EdgeInsets.only(top: size.height * 0.01),
                              child: Text(StringConstraint.steps,
                                  style: ComponentConstraint.headerTextStyle(
                                      size)),
                            )
                      : Container(),
                  widget.type == "Written"
                      ? Padding(
                          padding: EdgeInsets.only(
                              left: size.width * 0.015,
                              top: size.height * 0.01,
                              bottom: size.height * 0.01),
                          child: ListView.separated(
                              padding: const EdgeInsets.all(0),
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: recipeDetailedResponse
                                  .data!.recipeStep!.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      flex: 4,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                                top: size.height * 0.01),
                                            child: Text("Step ${index + 1}",
                                                style: ComponentConstraint
                                                    .headerTextStyle(size)),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                top: size.height * 0.01),
                                            child: Text(
                                                "${recipeDetailedResponse.data!.recipeStep![index].description}",
                                                style: ComponentConstraint
                                                    .subHeaderTextStyle(size)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    recipeDetailedResponse.data!
                                                    .recipeStep![index].file ==
                                                "" ||
                                            recipeDetailedResponse.data!
                                                    .recipeStep![index].file ==
                                                null ||
                                            recipeDetailedResponse.data!
                                                    .recipeStep![index].file ==
                                                "null"
                                        ? Container()
                                        : Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: size.width * 0.03),
                                            child: OpenContainerWrapper(
                                              path: "ViewImage",
                                              transitionType: _transitionType,
                                              closedBuilder: (BuildContext _,
                                                  VoidCallback openContainer) {
                                                return InkWellOverlay(
                                                    openContainer:
                                                        openContainer,
                                                    child: SizedBox(
                                                      height:
                                                          size.height * 0.13,
                                                      width: size.width * 0.3,
                                                      child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          child: ViewImage(
                                                            url: recipeDetailedResponse
                                                                .data!
                                                                .recipeStep![
                                                                    index]
                                                                .file
                                                                .toString(),
                                                          )),
                                                    ));
                                              },
                                              recipeName: recipeDetailedResponse
                                                  .data!.name
                                                  .toString(),
                                              coverPhoto: recipeDetailedResponse
                                                  .data!.recipeStep![index].file
                                                  .toString(),
                                              onClosed:
                                                  _showMarkedAsDoneSnackbar,
                                            ),
                                          ),
                                  ],
                                );
                              },
                              separatorBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.01),
                                  child: Container(
                                    height: size.height * 0.001,
                                    color: Colors.grey,
                                  ),
                                );
                              }),
                        )
                      : Container(),
                  SizedBox(height: size.height * 0.01),
                  recipeDetailedResponse.data!.notes == null ||
                          recipeDetailedResponse.data!.notes == "null"
                      ? Container()
                      : Text(StringConstraint.finalNote,
                          style: ComponentConstraint.headerTextStyle(size)),
                  recipeDetailedResponse.data!.notes == null ||
                          recipeDetailedResponse.data!.notes == "null"
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.only(top: size.height * 0.01),
                          child: Text(
                              recipeDetailedResponse.data!.notes == null
                                  ? ""
                                  : recipeDetailedResponse.data!.notes
                                      .toString(),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: ComponentConstraint.subHeaderTextStyle(
                                  size))),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  subListCheckType(
      {required Size size,
      required List<String> list,
      required List<bool> selectedList}) {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (context, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(list[index],
                    style: TextStyle(
                      fontSize: size.width * 0.037,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w600,
                    )),
                Checkbox(
                  activeColor: AppColors.appRedColor,
                  value: selectedList[index],
                  onChanged: (bool? val) {
                    setState(() {
                      selectedList[index] = val!;
                    });
                  },
                ), //Ch
              ],
            );
          });
    });
  }

  subListRadioType(
      {required Size size, required List<String> list, required int? data}) {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (context, index) {
            return Row(
              children: [
                Radio(
                  value: index,
                  groupValue: data,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      data = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
                Text(list[index],
                    style: TextStyle(
                      fontSize: size.width * 0.04,
                      fontFamily: AppFont.latoRegular,
                      fontWeight: FontWeight.w500,
                    )),
              ],
            );
          });
    });
  }

  translateFunction() async {
    ///Steps
    if (recipeDetailedResponse.data!.recipeType == "Written") {
      for (int i = 0;
          i < recipeDetailedResponse.data!.recipeStep!.length;
          i++) {
        recipeDetailedResponse.data!.recipeStep![i].description =
            await TranslateOwn.translateData(
                text: recipeDetailedResponse.data!.recipeStep![i].description
                    .toString());
      }
    }

    ///Ingredients
    for (int i = 0; i < recipeDetailedResponse.data!.ingredient!.length; i++) {
      recipeDetailedResponse.data!.ingredient![i].ingredient =
          await TranslateOwn.translateData(
              text: recipeDetailedResponse.data!.ingredient![i].ingredient
                  .toString());
    }

    /// Name
    recipeDetailedResponse.data!.name = await TranslateOwn.translateData(
        text: recipeDetailedResponse.data!.name.toString());

    /// Recipe Description
    recipeDetailedResponse.data!.description = await TranslateOwn.translateData(
        text: recipeDetailedResponse.data!.description.toString());

    ///Final Note
    recipeDetailedResponse.data!.notes = await TranslateOwn.translateData(
        text: recipeDetailedResponse.data!.notes.toString());
    setState(() {
      translatedData = false;
      startTranslate = true;
    });
  }
}
