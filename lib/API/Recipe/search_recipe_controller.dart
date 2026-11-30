import 'package:flutter/material.dart';

import '../../Constraint/get_user_data.dart';
import '../../Screen/Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';

import '../../Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../../Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

class SearchRecipeProvider extends ChangeNotifier {
  RecipeListRequest searchRecipeListRequest = RecipeListRequest();
  RecipeListBloc _searchRecipeListBloc = RecipeListBloc();
  int pageCount = 0;
  int _totalProduct = 0;
  List<RecipeList> searchRecipeListMain = [];
  List<Meta> metaList = [];
  bool _isLoading = true;
  bool isFilterApplied = false;
  bool get isLoading => _isLoading;

  // -------  Get All Data --------
  int get totalProduct => _totalProduct;
  List<RecipeList> get searchRecipeList => searchRecipeListMain;
  RecipeListBloc get searchRecipeBloc => _searchRecipeListBloc;

  /// ----- Default Constructor ---------
  SearchRecipeProvider() {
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
      required String? cookingTime,
      required String? search}) async {
    /// -------- Calling API -------
    getData(
        cookingTime: cookingTime,
        cuisineType: cuisineType,
        dietCategory: dietCategory,
        dishType: dishType,
        order: order,
        orderDirection: orderDirection,
        recipeIngredientCount: recipeIngredientCount,
        recipeTab: recipeTab,
        search: search);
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
      required String? cookingTime,
      required String? search}) async {
    pageCount = 0;
    searchRecipeListMain = [];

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
        recipeTab: recipeTab,
        search: search);
  }

  /// -------  Default Initializer for Recipe Listener --------
  Future<void> _initialize() async {
    recipeListen();
  }

  /// -------  Recipe Listener Class --------
  recipeListen() {
    _searchRecipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        _totalProduct = value.data!.meta!.total!;
        for (int i = 0; i < value.data!.data!.length; i++) {
          if (searchRecipeListMain
              .every((element) => element.id != value.data!.data![i].id)) {
            searchRecipeListMain.add(value.data!.data![i]);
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
      required String? cookingTime,
      required String? search}) {
    // Set loading to true before making the API call
    _isLoading = true;
    notifyListeners();

    pageCount = pageCount + 1;
    searchRecipeListRequest.limit = "10";
    searchRecipeListRequest.page = pageCount.toString();
    searchRecipeListRequest.myRecipe = getUserToken() == "" ? "" : "RECIPE";
    searchRecipeListRequest.cuisinesType = cuisineType;
    searchRecipeListRequest.diet_category = dietCategory;
    searchRecipeListRequest.dishType = dishType;
    searchRecipeListRequest.recipeIngredientCount = recipeIngredientCount;
    searchRecipeListRequest.recipeTab = recipeTab;
    searchRecipeListRequest.order = order;
    searchRecipeListRequest.orderDirection = orderDirection;
    searchRecipeListRequest.cookingTime = cookingTime;
    searchRecipeListRequest.search = search;
    _searchRecipeListBloc.recipeListDS(
        recipeListRequest: searchRecipeListRequest);
  }
}
