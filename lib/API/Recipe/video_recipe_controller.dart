import 'package:flutter/material.dart';

import '../../Constraint/get_user_data.dart';
import '../../Screen/Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';

import '../../Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../../Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

class VideoRecipeProvider extends ChangeNotifier {
  RecipeListRequest videoRecipeListRequest = RecipeListRequest();
  RecipeListBloc _videoRecipeListBloc = RecipeListBloc();
  int pageCount = 0;
  int _totalProduct = 0;
  List<RecipeList> videoRecipeListMain = [];
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // -------  Get All Data --------
  int get totalProduct => _totalProduct;
  List<RecipeList> get videoRecipeList => videoRecipeListMain;
  RecipeListBloc get videoRecipeBloc => _videoRecipeListBloc;

  /// ----- Default Constructor ---------
  VideoRecipeProvider() {
    _initialize();
  }

  /// -------  API Calling --------
  apiCall(
      {required List<int> cuisineType,
      required List<int> dietCategory,
      required List<int> dishType,
      required String? recipeIngredientCount,
      required List<String> recipeTab,
      required String order,
      required String orderDirection,
      required String? cookingTime}) async {
    /// -------- Calling API -------
    getData(
        cookingTime: cookingTime,
        cuisineType: cuisineType,
        dietCategory: dietCategory,
        dishType: dishType,
        order: order,
        orderDirection: orderDirection,
        recipeIngredientCount: recipeIngredientCount,
        recipeTab: recipeTab);
  }

  /// -------  API Calling --------
  freshAPICalling(
      {required List<int> cuisineType,
      required List<int> dietCategory,
      required List<int> dishType,
      required String? recipeIngredientCount,
      required List<String> recipeTab,
      required String order,
      required String orderDirection,
      required String? cookingTime}) async {
    pageCount = 0;
    videoRecipeListMain = [];
    notifyListeners();

    /// -------- Calling API -------
    getData(
        cookingTime: cookingTime,
        cuisineType: cuisineType,
        dietCategory: dietCategory,
        dishType: dishType,
        order: order,
        orderDirection: orderDirection,
        recipeIngredientCount: recipeIngredientCount,
        recipeTab: recipeTab);
  }

  /// -------  Default Initializer for Recipe Listener --------
  Future<void> _initialize() async {
    recipeListen();
  }

  /// -------  Recipe Listener Class --------
  recipeListen() {
    _videoRecipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        _totalProduct = value.data!.meta!.total!;
        for (int i = 0; i < value.data!.data!.length; i++) {
          if (videoRecipeListMain
              .every((element) => element.id != value.data!.data![i].id)) {
            videoRecipeListMain.add(value.data!.data![i]);
          }
        }
        // Set loading to false when API call completes or encounters an error
        _isLoading = false;
        notifyListeners();
      }

      if (value.isError()) {
        // Set loading to false when API call completes or encounters an error
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  /// -------  Recipe Request Class --------
  getData(
      {required List<int> cuisineType,
      required List<int> dietCategory,
      required List<int> dishType,
      required String? recipeIngredientCount,
      required List<String> recipeTab,
      required String? order,
      required String orderDirection,
      required String? cookingTime}) {
    // Set loading to true before making the API call
    _isLoading = true;
    notifyListeners();

    pageCount = pageCount + 1;
    videoRecipeListRequest.limit = "10";
    videoRecipeListRequest.page = pageCount.toString();
    videoRecipeListRequest.myRecipe = getUserToken() == "" ? "" : "RECIPE";
    videoRecipeListRequest.cuisinesType = cuisineType;
    videoRecipeListRequest.diet_category = dietCategory;
    videoRecipeListRequest.dishType = dishType;
    videoRecipeListRequest.recipeIngredientCount = recipeIngredientCount;
    videoRecipeListRequest.recipeTab = recipeTab;
    videoRecipeListRequest.order = order;
    videoRecipeListRequest.orderDirection = orderDirection;
    videoRecipeListRequest.cookingTime = cookingTime;
    _videoRecipeListBloc.recipeListDS(
        recipeListRequest: videoRecipeListRequest);
  }
}
