/// recipe screen
import 'package:animate_icons/animate_icons.dart';
import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:foodism/API/Recipe/recipe_controller.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Filter%20Utils/cooking_time_filter.dart';
import 'package:foodism/Filter%20Utils/cuisinessTypeFilter.dart';
import 'package:foodism/Filter%20Utils/diet_category_list.dart';
import 'package:foodism/Filter%20Utils/dishTypeFilter.dart';
import 'package:foodism/Filter%20Utils/ingrediants_filter.dart';
import 'package:foodism/Filter%20Utils/sort_filter.dart';
import 'package:foodism/Screen/Following%20Page/model/bloc/following_bloc.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';
import 'package:foodism/Utils/loginOrSignup.dart';
import 'package:foodism/Utils/tab_controller.dart';
import 'package:foodism/Utils/translate_data.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../API/Recipe/video_recipe_controller.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Loading/constants.dart';
import '../../../Loading/newsCardSkelton.dart';
import '../../../Utils/bottomNavigationController.dart';
import '../../../Utils/bottomsheet_header.dart';
import '../../../Utils/buildElevatedButton.dart';
import '../../../Utils/buildRedButton.dart';
import '../../../no_data_found.dart';
import '../../Intro/Home Screen/filter_intro.dart';
import '../Helper/open_container.dart';
import '../Helper/recipe_view_widget.dart';
import '../model.dart';

int? cooking;
int? ingredients;
int? sort;

int? videoCooking;
int? videoIngredients;
int? videoSort;

class BuildRecipes extends StatefulWidget {
  const BuildRecipes({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  State<BuildRecipes> createState() => _BuildRecipesState();
}

class _BuildRecipesState extends State<BuildRecipes> {
  late AnimateIconController c1;
  bool showAll = true;
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  bool showFilter = true;
  bool value = true;

  // List<RecipeList> recipeListMain = [];
  int tabIndex = 1;
  List<int> dietSelectedValue = [];
  List<int> cuisinesSelectedValue = [];
  List<int> dishSelectedValue = [];
  List<int> videoDietSelectedValue = [];
  List<int> videoCuisinesSelectedValue = [];
  List<int> videoDishSelectedValue = [];
  int pageCount = 0;
  ScrollController _scrollController = ScrollController();
  // RecipeListBloc recipeListBloc = RecipeListBloc();
  // int total = 0;
  // RecipeListRequest recipeListRequest = RecipeListRequest();
  FollowingBloc followingBloc = FollowingBloc();
  FollowingResponse followingResponse = FollowingResponse();
  FilterIntro recipeFilterIntro = FilterIntro();
  RecipeProvider recipeProvider = RecipeProvider();
  VideoRecipeProvider videoRecipeProvider = VideoRecipeProvider();

  // getData() {
  //   pageCount = pageCount + 1;
  //   recipeListRequest.limit = "10";
  //   recipeListRequest.page = pageCount.toString();
  //   recipeListRequest.myRecipe = getUserToken() == "" ? "" : "RECIPE";
  //   recipeListRequest.cuisinesType = cuisinesSelectedValue;
  //   recipeListRequest.diet_category = dietSelectedValue;
  //   recipeListRequest.dishType = dishSelectedValue;
  //   recipeListRequest.recipeIngredientCount = ingredients == null
  //       ? null
  //       : ingredients == 0
  //           ? "5"
  //           : ingredients == 1
  //               ? "5-7"
  //               : "7+";
  //   recipeListRequest.recipeTab = showAll == true ? [] : ["Video"];
  //   recipeListRequest.order = sort == 0 ? "reaction" : "created_at";
  //   recipeListRequest.orderDirection = sort == 0
  //       ? "desc"
  //       : sort == 1
  //           ? "asc"
  //           : sort == 2
  //               ? "desc"
  //               : "c2u";
  //   recipeListRequest.cookingTime = cooking == 0
  //       ? "30"
  //       : cooking == 1
  //           ? "30-60"
  //           : cooking == 2
  //               ? "60+"
  //               : null;
  //   recipeListRequest.myRecipe = "";
  //
  //   // recipeListBloc.recipeListDS(recipeListRequest: recipeListRequest);
  // }

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  _scrollListener() {
    if (_scrollController.position.atEdge) {
      if (_scrollController.position.pixels != 0) {
        // print("Frfrrffrfr=> ${recipeProvider.recipeList.length}");
        // print("Frfrrffrfrecedckedfefedifed=> ${recipeProvider.totalProduct}");
        if (recipeProvider.recipeList.length < recipeProvider.totalProduct) {
          ///---------------TabIndex is 1 than RecipeProvider controller class API call and new data load in pagination form-------
          if (tabIndex == 1) {
            context.read<RecipeProvider>().apiCall(
                cuisineType: [],
                dietCategory: [],
                dishType: [],
                recipeIngredientCount: null,
                recipeTab: [],
                order: 'reaction',
                orderDirection: 'c2u',
                cookingTime: null);
          } else {
            ///---------------TabIndex is 2 than VideoRecipeProvider controller class API call and new data load in pagination form-------
            context.read<VideoRecipeProvider>().apiCall(
                cuisineType: [],
                dietCategory: [],
                dishType: [],
                recipeIngredientCount: null,
                recipeTab: ["video"],
                order: 'reaction',
                orderDirection: 'c2u',
                cookingTime: null);
          }

          // recipeProvider.recipeListMain = [];
          //
          // /// ------- Calling New Data (Pagination) -----------
          // context.read<RecipeProvider>().apiCall(
          //     cuisineType: cuisinesSelectedValue,
          //     dietCategory: dietSelectedValue,
          //     dishType: dishSelectedValue,
          //     recipeIngredientCount: ingredients == null
          //         ? null
          //         : ingredients == 0
          //             ? "5"
          //             : ingredients == 1
          //                 ? "5-7"
          //                 : "7+",
          //     recipeTab: showAll == true ? [] : ["Video"],
          //     order: 'reaction',
          //     orderDirection: sort == 0
          //         ? "desc"
          //         : sort == 1
          //             ? "asc"
          //             : sort == 2
          //                 ? "desc"
          //                 : "c2u",
          //     cookingTime: cooking == 0
          //         ? "30"
          //         : cooking == 1
          //             ? "30-60"
          //             : cooking == 2
          //                 ? "60+"
          //                 : null);
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();

    cooking = null;
    ingredients = null;
    sort = null;

    ///-------------Recipe Provider-----------------
    recipeProvider = context.read<RecipeProvider>();

    ///-------------VideoRecipe Provider-----------------
    videoRecipeProvider = context.read<VideoRecipeProvider>();
    // recipeListMain = StringListConstraint.recipeListMain;
    // getData();
    _scrollController.addListener(_scrollListener);
    c1 = AnimateIconController();
    recipeFilterIntro.createTutorial();

    // Provider.of<RecipeProvider>(context,listen: false).pageCount = 0;
    // recipeListBlocListen();
  }

  RefreshController _refreshController =
  RefreshController(initialRefresh: false);

  bool loader = false;
  bool translateProcess = false;
  int translateIndex = 0;
  List<RecipeTranslate> translatedList = [];

  void _onRefresh() async {
    ///----------Filter data clear----------------
    loader = true;
    pageCount = 0;
    cooking = null;
    ingredients = null;
    sort = null;
    cuisinesSelectedValue.clear();
    dietSelectedValue.clear();
    dishSelectedValue.clear();
    pageCount = 0;

    ///---------Model Data Clear and API call again------------
    recipeProvider = context.read<RecipeProvider>();
    recipeProvider.recipeList.clear();
    recipeProvider.pageCount = 0;
    recipeProvider.apiCall(
        cuisineType: [],
        dietCategory: [],
        dishType: [],
        recipeIngredientCount: null,
        recipeTab: [],
        order: 'reaction',
        orderDirection: 'c2u',
        cookingTime: null);
    // getData();
    loader = false;
    _refreshController.refreshCompleted(resetFooterState: true);
  }

  void _onLoading() async {
    // if (recipeListMain.length < StringConstraint.totalRecipe) {
    //   getData();
    //   _refreshController.loadComplete();
    // } else {
    //   _refreshController.loadNoData();
    // }
  }

  @override
  void dispose() {
    ///------------Filter Applied and move to another page and revisit this page again than model data clear and API call again-----------
    ///------------All Recipe------------------
    if (recipeProvider.fillterScreenCondition == true) {
      recipeProvider.recipeList.clear();
      recipeProvider.pageCount = 0;
      recipeProvider.apiCall(
          cuisineType: [],
          dietCategory: [],
          dishType: [],
          recipeIngredientCount: null,
          recipeTab: [],
          order: 'reaction',
          orderDirection: 'c2u',
          cookingTime: null);

      ///-----------Video Recipe----------------
      videoRecipeProvider.videoRecipeList.clear();
      videoRecipeProvider.pageCount = 0;
      videoRecipeProvider.apiCall(
          cuisineType: [],
          dietCategory: [],
          dishType: [],
          recipeIngredientCount: null,
          recipeTab: ["video"],
          order: 'reaction',
          orderDirection: 'c2u',
          cookingTime: null);

      recipeProvider.fillterScreenCondition = false;
    } else {
      ///----------Filter not applied and move to another page and revisit this page again than after 10 index all data clear in model----------
      recipeProvider.recipeList
          .removeRange(10, recipeProvider.recipeList.length);
      recipeProvider.fillterScreenCondition = false;
    }
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // RecipeProvider recipeProvider = context.watch<RecipeProvider>();

    if (Provider.of<APICallingController>(context, listen: true).value ==
        true) {
      // recipeListMain.clear();
      recipeProvider.recipeList.clear();
      recipeProvider.pageCount = 0;
      recipeProvider.apiCall(
          cuisineType: [],
          dietCategory: [],
          dishType: [],
          recipeIngredientCount: null,
          recipeTab: [],
          order: 'reaction',
          orderDirection: 'c2u',
          cookingTime: null);

      ///-----------Video Recipe----------------
      videoRecipeProvider.videoRecipeList.clear();
      videoRecipeProvider.pageCount = 0;
      videoRecipeProvider.apiCall(
          cuisineType: [],
          dietCategory: [],
          dishType: [],
          recipeIngredientCount: null,
          recipeTab: ["video"],
          order: 'reaction',
          orderDirection: 'c2u',
          cookingTime: null);

      pageCount = 0;
      StringConstraint.totalRecipe = 0;
      Provider.of<APICallingController>(context, listen: false)
          .changeValue(false);
      // getData();
    }

    if (Provider.of<AppWalkThroughChanger>(context, listen: true)
        .recipeFilterWalk ==
        true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          recipeFilterIntro.showTutorial(context);
        });
        Provider.of<AppWalkThroughChanger>(context, listen: false)
            .recipeFilterValue(false);
      });
    }

    if (Provider.of<RecipeTreatChangeNotifier>(context, listen: true)
        .recipeTreat
        .id !=
        null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        for (int i = 0; i < recipeProvider.recipeListMain.length; i++) {
          if (recipeProvider.recipeListMain[i].id ==
              Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
                  .recipeTreat
                  .id) {
            recipeProvider.recipeListMain[i].reaction =
                Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
                    .recipeTreat
                    .reaction;
            recipeProvider.recipeListMain[i].recipeViewCount =
                Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
                    .recipeTreat
                    .count;
            Provider.of<RecipeTreatChangeNotifier>(context, listen: false)
                .changeRecipeTreatValue(RecipeTreatModel());
            break;
          }
        }
      });
    }

    return NotificationListener<UserScrollNotification>(
      onNotification: (notification) {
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
      child: Expanded(
        child: Column(
          children: [
            Container(
              color: AppColors.lightRed,
              //  height: widget.size.height * 0.08,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: widget.size.width * 0.7,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          /// Recipes
                          Flexible(
                            child: BuildElevatedRounded(
                                text: StringConstraint.allRecipes,
                                onTap: () {
                                  if (showAll == false) {
                                    setState(() {
                                      tabIndex = 1;
                                      showAll = true;
                                      // recipeListMain.clear();
                                      pageCount = 0;
                                      // cooking = null;
                                      // ingredients = null;
                                      // sort = null;
                                      // cuisinesSelectedValue.clear();
                                      // dietSelectedValue.clear();
                                      // dishSelectedValue.clear();

                                      // translatedList.clear();
                                      // recipeProvider.recipeList.clear();
                                      // recipeProvider.pageCount = 0;
                                      // recipeProvider.apiCall(
                                      //     cuisineType: [],
                                      //     dietCategory: [],
                                      //     dishType: [],
                                      //     recipeIngredientCount: null,
                                      //     recipeTab: [],
                                      //     order: 'reaction',
                                      //     orderDirection: 'c2u',
                                      //     cookingTime: null);
                                      // getData();
                                    });
                                  }
                                },
                                background: showAll == true
                                    ? AppColors.appRedColor
                                    : Colors.white,
                                textColor: showAll == true
                                    ? Colors.white
                                    : Colors.black,
                                whichData: StringConstraint.recipes),
                          ),

                          /// Video Recipes
                          Flexible(
                            child: BuildElevatedRounded(
                                text: StringConstraint.videoRecipes,
                                onTap: () {
                                  if (showAll == true) {
                                    setState(() {
                                      tabIndex = 2;
                                      showAll = false;
                                      // recipeListMain.clear();
                                      pageCount = 0;
                                      // cooking = null;
                                      // ingredients = null;
                                      // sort = null;
                                      // cuisinesSelectedValue.clear();
                                      // dietSelectedValue.clear();
                                      // dishSelectedValue.clear();

                                      translatedList.clear();
                                      // videoRecipeProvider.videoRecipeList
                                      //     .clear();
                                      // videoRecipeProvider.pageCount = 0;
                                      // videoRecipeProvider.apiCall(
                                      //     cuisineType: [],
                                      //     dietCategory: [],
                                      //     dishType: [],
                                      //     recipeIngredientCount: null,
                                      //     recipeTab: ["video"],
                                      //     order: 'reaction',
                                      //     orderDirection: 'c2u',
                                      //     cookingTime: null);
                                      // getData();
                                    });
                                  }
                                },
                                background: showAll == false
                                    ? AppColors.appRedColor
                                    : Colors.white,
                                textColor: showAll == false
                                    ? Colors.white
                                    : Colors.black,
                                whichData: StringConstraint.recipes),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      key: recipeFilterIntro.recipeFilterBoxKey,
                      child: AnimateIcons(
                        startIcon: Icons.filter_alt_outlined,
                        endIcon: Icons.filter_alt_outlined,
                        onStartIconPress: () {
                          modelSheetView();
                          return true;
                        },
                        onEndIconPress: () {
                          modelSheetView();
                          return true;
                        },
                        controller: c1,
                        startIconColor: Colors.black,
                        endIconColor: Colors.black,
                        size: widget.size.width * 0.08,
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: SmartRefresher(
                enablePullUp: true,
                controller: _refreshController,
                enableTwoLevel: false,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                footer: CustomFooter(
                  builder: (BuildContext context, LoadStatus? mode) {
                    Widget body;
                    if (mode == LoadStatus.idle) {
                      body = CircularProgressIndicator(
                          color: AppColors.appRedColor);
                    } else if (mode == LoadStatus.loading) {
                      body = CircularProgressIndicator(
                          color: AppColors.appRedColor);
                    } else if (mode == LoadStatus.failed) {
                      body = Text(
                        recipeProvider.recipeList.isEmpty ||
                            videoRecipeProvider.videoRecipeList.isEmpty
                            ? ""
                            : StringConstraint.loadRetry,
                        style:
                        RefreshIndicatorClass.refreshIndicatorText(context),
                      );
                    } else if (mode == LoadStatus.canLoading) {
                      body = Text(
                        recipeProvider.recipeList.isEmpty ||
                            videoRecipeProvider.videoRecipeList.isEmpty
                            ? ""
                            : StringConstraint.releaseToLoad,
                        style:
                        RefreshIndicatorClass.refreshIndicatorText(context),
                      );
                    } else {
                      body = Text(
                        recipeProvider.recipeList.isEmpty ||
                            videoRecipeProvider.videoRecipeList.isEmpty
                            ? ""
                            : StringConstraint.letsKetchupSoon,
                        style:
                        RefreshIndicatorClass.refreshIndicatorText(context),
                      );
                    }
                    return SizedBox(
                      height: 55.0,
                      child: Center(child: body),
                    );
                  },
                ),
                header: RefreshIndicatorClass.refreshIndicatorHeader(),
                child: ListViewWidget(widget.size),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Product Grid View Stream Class
  // Widget _ListViewWidget(Size size) => StreamBuilder<RecipeListState>(
  //     stream: recipeListBloc.recipeState,
  //     builder: (context, snapshot) {
  //       if (snapshot.data?.isLoading() ?? false) {
  //         return recipeListMain.isEmpty && loader == false
  //             ? ListView.separated(
  //                 itemCount: 5,
  //                 shrinkWrap: true,
  //                 itemBuilder: (context, index) => const NewsCardSkelton(),
  //                 separatorBuilder: (context, index) =>
  //                     const SizedBox(height: defaultPadding),
  //               )
  //             : ListViewWidget(size);
  //       }
  //       if (snapshot.data?.isCompleted() ?? false) {
  //         return ListViewWidget(size);
  //       }
  //       if (snapshot.data?.isError() ?? false) {
  //         return recipeListMain.isNotEmpty && loader == false
  //             ? CustomLoader(size: size.width * 0.2)
  //             : const NoDataFoundColumn(text: StringConstraint.noDataFound);
  //       }
  //       return ListViewWidget(size);
  //     });

  Widget ListViewWidget(size) {
    ///------------TabIndex value 1 so AllRecipes Tab data display otherwise TabIndex value 2 so display VideoRecipes Tab data------------
    if (tabIndex == 1) {
      return recipeProvider.isLoading == true &&
          recipeProvider.recipeList.isEmpty
          ?
      ListView.separated(
        itemCount: 5,
        shrinkWrap: true,
        itemBuilder: (context, index) => const NewsCardSkelton(),
        separatorBuilder: (context, index) =>
        const SizedBox(height: defaultPadding),
      ) :
      recipeProvider.recipeList.isEmpty
          ?
      const NoDataFoundColumn(text: StringConstraint.noDataFound)


          : ListView.builder(
        padding: const EdgeInsets.all(0),
        itemCount: Provider.of<RecipeProvider>(context, listen: true)
            .recipeList
            .length,
        shrinkWrap: true,
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          return OpenContainerWrapper(
            path: "Recipe",
            transitionType: _transitionType,
            closedBuilder: (BuildContext _, VoidCallback openContainer) {
              return RecipeViewWidget(
                openContainer: openContainer,
                size: widget.size,
                onTranslatePress: () async {
                  if (getUserToken() == "") {
                    loginOrSignupBottomSheet(context);
                  } else {
                    translateIndex = index;
                    if (translatedList.every((element) =>
                    element.id.toString() !=
                        recipeProvider.recipeList[index].id.toString())) {
                      setState(() {
                        translateProcess = true;
                      });
                      translatedList.add(RecipeTranslate(
                          id: recipeProvider.recipeList[index].id,
                          name: recipeProvider.recipeList[index].name));
                      recipeProvider.recipeList[index].name =
                      await TranslateOwn.translateData(
                          text: recipeProvider.recipeList[index].name
                              .toString());
                    } else {
                      for (int i = 0; i < translatedList.length; i++) {
                        if (recipeProvider.recipeList[index].id
                            .toString() ==
                            translatedList[i].id.toString()) {
                          recipeProvider.recipeList[index].name =
                              translatedList[i].name;
                          translatedList.removeAt(i);
                          // return ;

                        }
                      }
                    }
                    setState(() {
                      translateProcess = false;
                    });
                  }
                },
                recipeList: recipeProvider.recipeList[index],
                value: translateProcess,
                index: index,
                translateIndex: translateIndex,
                text: translatedList.every((element) =>
                element.id.toString() !=
                    recipeProvider.recipeList[index].id.toString())
                    ? "Translate"
                    : "See Original",
              );
            },
            onClosed: _showMarkedAsDoneSnackbar,
            type: recipeProvider.recipeList[index].recipeType.toString(),
            recipeName: recipeProvider.recipeList[index].name.toString(),
            recipeId: recipeProvider.recipeList[index].id.toString(),
          );
        },
      );
    } else {
      return videoRecipeProvider.isLoading == true &&
          videoRecipeProvider.videoRecipeList.isEmpty
          ? ListView.separated(
        itemCount: 5,
        shrinkWrap: true,
        itemBuilder: (context, index) => const NewsCardSkelton(),
        separatorBuilder: (context, index) =>
        const SizedBox(height: defaultPadding),
      ) :

      videoRecipeProvider.videoRecipeList.isEmpty
          ?
      const NoDataFoundColumn(text: StringConstraint.noDataFound)



    : ListView.builder(
        padding: const EdgeInsets.all(0),
        itemCount: Provider.of<VideoRecipeProvider>(context, listen: true)
            .videoRecipeList
            .length,
        shrinkWrap: true,
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          return OpenContainerWrapper(
            path: "Recipe",
            transitionType: _transitionType,
            closedBuilder: (BuildContext _, VoidCallback openContainer) {
              return RecipeViewWidget(
                openContainer: openContainer,
                size: widget.size,
                onTranslatePress: () async {
                  if (getUserToken() == "") {
                    loginOrSignupBottomSheet(context);
                  } else {
                    translateIndex = index;
                    if (translatedList.every((element) =>
                    element.id.toString() !=
                        videoRecipeProvider.videoRecipeList[index].id
                            .toString())) {
                      setState(() {
                        translateProcess = true;
                      });
                      translatedList.add(RecipeTranslate(
                          id: videoRecipeProvider
                              .videoRecipeList[index].id,
                          name: videoRecipeProvider
                              .videoRecipeList[index].name));
                      videoRecipeProvider.videoRecipeList[index].name =
                      await TranslateOwn.translateData(
                          text: videoRecipeProvider
                              .videoRecipeList[index].name
                              .toString());
                    } else {
                      for (int i = 0; i < translatedList.length; i++) {
                        if (videoRecipeProvider.videoRecipeList[index].id
                            .toString() ==
                            translatedList[i].id.toString()) {
                          videoRecipeProvider.videoRecipeList[index]
                              .name = translatedList[i].name;
                          translatedList.removeAt(i);
                          // return ;

                        }
                      }
                    }
                    setState(() {
                      translateProcess = false;
                    });
                  }
                },
                recipeList: videoRecipeProvider.videoRecipeList[index],
                value: translateProcess,
                index: index,
                translateIndex: translateIndex,
                text: translatedList.every((element) =>
                element.id.toString() !=
                    videoRecipeProvider.videoRecipeList[index].id
                        .toString())
                    ? "Translate"
                    : "See Original",
              );
            },
            onClosed: _showMarkedAsDoneSnackbar,
            type: videoRecipeProvider.videoRecipeList[index].recipeType
                .toString(),
            recipeName: videoRecipeProvider.videoRecipeList[index].name
                .toString(),
            recipeId:
            videoRecipeProvider.videoRecipeList[index].id.toString(),
          );
        },
      );
    }
  }

  /// Model Sheet View
  modelSheetView() {
    int selectedFilter = 0;
    int videoSelectedFilter = 0;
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
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      BottomSheetHeader(
                        text: StringConstraint.recipesFilter,
                        size: size,
                        onTap: () {
                          Navigator.pop(context);
                        },
                        onFilterTapped: () {
                          // recipeListMain.clear();
                          if (tabIndex == 1) {
                            cooking = null;
                            ingredients = null;
                            sort = null;
                            cuisinesSelectedValue.clear();
                            dietSelectedValue.clear();
                            dishSelectedValue.clear();
                            pageCount = 0;
                            recipeProvider.recipeList.clear();
                            recipeProvider.pageCount = 0;
                            recipeProvider.apiCall(
                                cuisineType: [],
                                dietCategory: [],
                                dishType: [],
                                recipeIngredientCount: null,
                                recipeTab: [],
                                order: 'reaction',
                                orderDirection: 'c2u',
                                cookingTime: null);



                          } else {
                            videoCooking = null;
                            videoIngredients = null;
                            videoSort = null;
                            videoCuisinesSelectedValue.clear();
                            videoDietSelectedValue.clear();
                            videoDishSelectedValue.clear();
                            pageCount = 0;
                            ///-----------Video Recipe----------------
                            videoRecipeProvider.videoRecipeList.clear();
                            videoRecipeProvider.pageCount = 0;
                            videoRecipeProvider.apiCall(
                                cuisineType: [],
                                dietCategory: [],
                                dishType: [],
                                recipeIngredientCount: null,
                                recipeTab: ["video"],
                                order: 'reaction',
                                orderDirection: 'c2u',
                                cookingTime: null);
                          }

                          // getData();
                          Navigator.pop(context);
                        },
                        showFilterIcon: true,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: size.width * 0.35,
                            height: size.height * 0.55,
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: size.width * 0.02),
                                  child: ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: StringListConstraint
                                          .recipeMainFilterList.length,
                                      itemBuilder: (context, index) {
                                        if (tabIndex == 1) {
                                          return InkWell(
                                            onTap: () {
                                              setState(() {
                                                selectedFilter = index;
                                              });
                                            },
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: size.width * 0.01,
                                                  vertical: size.height * 0.012),
                                              child: Text(
                                                StringListConstraint
                                                    .recipeMainFilterList[index],
                                                textAlign: TextAlign.justify,
                                                style: TextStyle(
                                                  fontSize: size.width * 0.042,
                                                  fontFamily: AppFont.latoRegular,
                                                  fontWeight:
                                                  selectedFilter == index
                                                      ? FontWeight.w600
                                                      : FontWeight.w500,
                                                  decoration:
                                                  selectedFilter == index
                                                      ? TextDecoration.underline
                                                      : TextDecoration.none,
                                                  decorationColor:
                                                  selectedFilter == index
                                                      ? AppColors.appRedColor
                                                      : Colors.transparent,
                                                  decorationThickness: 2,
                                                ),
                                              ),
                                            ),
                                          );
                                        } else {
                                          return InkWell(
                                            onTap: () {
                                              setState(() {
                                                videoSelectedFilter = index;
                                              });
                                            },
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: size.width * 0.01,
                                                  vertical: size.height * 0.012),
                                              child: Text(
                                                StringListConstraint
                                                    .recipeMainFilterList[index],
                                                textAlign: TextAlign.justify,
                                                style: TextStyle(
                                                  fontSize: size.width * 0.042,
                                                  fontFamily: AppFont.latoRegular,
                                                  fontWeight:
                                                  videoSelectedFilter == index
                                                      ? FontWeight.w600
                                                      : FontWeight.w500,
                                                  decoration:
                                                  videoSelectedFilter == index
                                                      ? TextDecoration.underline
                                                      : TextDecoration.none,
                                                  decorationColor:
                                                  videoSelectedFilter == index
                                                      ? AppColors.appRedColor
                                                      : Colors.transparent,
                                                  decorationThickness: 2,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                      }),
                                )
                              ],
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: size.width * 0.7,
                              height: size.height * 0.55,
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10))),
                              child: selectedFilter == 0
                                  ? DietCategoryFilter(
                                  size: size,
                                  list: StringListConstraint.dietCategory,
                                  selectedList: tabIndex == 1
                                      ? dietSelectedValue
                                      : videoDietSelectedValue)
                                  : selectedFilter == 1
                                  ? CuisinesTypeFilter(
                                  size: size,
                                  list: StringListConstraint.cuisinesType,
                                  selectedList: tabIndex == 1
                                      ? cuisinesSelectedValue
                                      : videoCuisinesSelectedValue)
                                  : selectedFilter == 2
                                  ? CookingTimeFilter(
                                size: size,
                                list:
                                StringListConstraint.cookingTime,
                              )
                                  : selectedFilter == 3
                                  ? IngrediantsFilter(
                                size: size,
                                list: StringListConstraint
                                    .ingredientsUsed,
                              )
                                  : selectedFilter == 4
                                  ? DishTypeFilter(
                                  size: size,
                                  list: StringListConstraint
                                      .dishType,
                                  selectedList: tabIndex == 1
                                      ? dishSelectedValue
                                      : videoDishSelectedValue)
                                  : SortFilter(
                                  size: size,
                                  list: StringListConstraint
                                      .sortRecipe),
                            ),
                          ),
                        ],
                      ),
                      // Padding(
                      //   padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
                      //   child: SizedBox(
                      //     height: size.height * 0.06,
                      //     // width: size.width * 0.9,
                      //     child: ElevatedButton(
                      //       onPressed: (){},
                      //       style: ElevatedButton.styleFrom(
                      //           primary: AppColors.appRedColor,
                      //           shape: RoundedRectangleBorder(
                      //               borderRadius: BorderRadius.circular(15))),
                      //       child: Text(StringConstraint.apply,
                      //           style: TextStyle(
                      //               fontFamily: AppFont.latoRegular,
                      //               fontSize: size.width * 0.05)),
                      //     ),
                      //   ),
                      // ),
                      buildButton(
                        size: size,
                        fontSize: 0.05,
                        heightSize: 0.08,
                        widthSize: 0.9,
                        text: StringConstraint.apply,
                        onTap: () {
                          setState(() {
                            pageCount = 0;
                            // recipeListMain.clear();
                          });
                          Navigator.pop(context);

                          ///----------TabIndex value is 1 than AllRecipe tab filter api will call and according that data display
                          ///Otherwise TabIndex value is 2 than display VideoRecipe tab filter api call and according that data display-------
                          if (tabIndex == 1) {
                            recipeProvider.fillterScreenCondition = true;
                            recipeProvider.freshAPICalling(
                                cuisineType: cuisinesSelectedValue,
                                dietCategory: dietSelectedValue,
                                dishType: dishSelectedValue,
                                recipeIngredientCount: ingredients == null
                                    ? null
                                    : ingredients == 0
                                    ? "5"
                                    : ingredients == 1
                                    ? "5-7"
                                    : "7+",
                                recipeTab: [],
                                order: 'reaction',
                                orderDirection: sort == 0
                                    ? "desc"
                                    : sort == 1
                                    ? "asc"
                                    : sort == 2
                                    ? "desc"
                                    : "c2u",
                                cookingTime: cooking == 0
                                    ? "30"
                                    : cooking == 1
                                    ? "30-60"
                                    : cooking == 2
                                    ? "60+"
                                    : null);
                          } else {
                            recipeProvider.fillterScreenCondition = true;
                            videoRecipeProvider.freshAPICalling(
                                cuisineType: videoCuisinesSelectedValue,
                                dietCategory: videoDietSelectedValue,
                                dishType: videoDishSelectedValue,
                                recipeIngredientCount: videoIngredients == null
                                    ? null
                                    : videoIngredients == 0
                                    ? "5"
                                    : videoIngredients == 1
                                    ? "5-7"
                                    : "7+",
                                recipeTab: ["Video"],
                                order: 'reaction',
                                orderDirection: videoSort == 0
                                    ? "desc"
                                    : videoSort == 1
                                    ? "asc"
                                    : videoSort == 2
                                    ? "desc"
                                    : "c2u",
                                cookingTime: videoCooking == 0
                                    ? "30"
                                    : videoCooking == 1
                                    ? "30-60"
                                    : videoCooking == 2
                                    ? "60+"
                                    : null);
                          }

                          // getData();
                        },
                      ),
                    ],
                  ),
                );
              });
        });
  }
}
