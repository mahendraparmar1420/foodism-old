import 'package:flutter/material.dart';

import '../../Constraint/get_user_data.dart';
import '../../Screen/Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';
import '../../Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../../Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

class RecipeProvider extends ChangeNotifier {
  RecipeListRequest recipeListRequest = RecipeListRequest();
  RecipeListBloc _recipeListBloc = RecipeListBloc();
  int pageCount = 0;
  int _totalProduct = 0;
  List<RecipeList> recipeListMain = [];
  bool _isLoading = false;
  int recipeListLength = 0;
  bool get isLoading => _isLoading;
  bool fillterScreenCondition = false;

  // -------  Get All Data --------
  int get totalProduct => _totalProduct;
  List<RecipeList> get recipeList => recipeListMain;
  RecipeListBloc get recipeBloc => _recipeListBloc;
  // bool get isFillterScreenConditon => _fillterScreenCondition;

  // set isFillterScreenConditon(bool isload) {
  //   _fillterScreenCondition = isload;
  //   notifyListeners();
  // }

  /// ----- Default Constructor ---------
  RecipeProvider() {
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
    recipeList.clear();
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
    _recipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        _totalProduct = value.data!.meta!.total!;
        for (int i = 0; i < value.data!.data!.length; i++) {
          if (recipeListMain
              .every((element) => element.id != value.data!.data![i].id)) {
            recipeListMain.add(value.data!.data![i]);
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
    recipeListRequest.limit = "10";
    recipeListRequest.page = pageCount.toString();
    recipeListRequest.myRecipe = getUserToken() == "" ? "" : "RECIPE";
    recipeListRequest.cuisinesType = cuisineType;
    recipeListRequest.diet_category = dietCategory;
    recipeListRequest.dishType = dishType;
    recipeListRequest.recipeIngredientCount = recipeIngredientCount;
    recipeListRequest.recipeTab = recipeTab;
    recipeListRequest.order = order;
    recipeListRequest.orderDirection = orderDirection;
    recipeListRequest.cookingTime = cookingTime;
    _recipeListBloc.recipeListDS(recipeListRequest: recipeListRequest);
  }
}
