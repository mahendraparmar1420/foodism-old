import 'package:animate_icons/animate_icons.dart';
import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/event_list_state.dart';
import 'package:foodism/Screen/Search/Controller/build_search_events.dart';
import 'package:foodism/Screen/Search/Controller/build_search_profiles.dart';
import 'package:foodism/Screen/Search/Controller/build_search_treat.dart';
import 'package:foodism/Screen/Search/model/bloc/profile_filter_bloc.dart';
import 'package:foodism/Screen/Search/model/bloc/suggestion_event_bloc.dart';
import 'package:foodism/Screen/Search/model/bloc/suggestion_profile_bloc.dart';
import 'package:foodism/Screen/Search/model/bloc/suggestion_recipe_bloc.dart';
import 'package:foodism/Screen/Search/model/bloc/suggestion_treat_bloc.dart';
import 'package:foodism/Screen/Search/model/entity/profile_filter_request.dart';
import 'package:foodism/Screen/Search/model/entity/recipe_suggestion_request.dart';
import 'package:foodism/Screen/Search/model/entity/suggestion_recipe_model.dart';
import 'package:foodism/Screen/Search/model/state/profile_filter_state.dart';
import 'package:foodism/Screen/Search/model/state/suggestion_recipe_state.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/no_data_found.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:substring_highlight/substring_highlight.dart';

import '../../API/Recipe/search_recipe_controller.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Constraint/string_constraint.dart';
import '../../Filter Utils/cooking_time_filter.dart';
import '../../Filter Utils/cuisinessTypeFilter.dart';
import '../../Filter Utils/diet_category_list.dart';
import '../../Filter Utils/dishTypeFilter.dart';
import '../../Filter Utils/ingrediants_filter.dart';
import '../../Filter Utils/sort_filter.dart';
import '../../Filter Utils/treat_category_filter.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/bottomNavigationController.dart';
import '../../Utils/bottomsheet_header.dart';
import '../../Utils/buildRedButton.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/event_all_filter.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/no_data_found.dart';
import '../../Utils/subListType.dart';
import '../City/entity/city_response.dart';
import '../Home_screen/Events/events_screen.dart';
import '../Home_screen/Events/model/bloc/event_list_bloc.dart';
import '../Home_screen/Events/model/entity/event_list_request.dart';
import '../Home_screen/Events/model/entity/event_list_response.dart';
import '../Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_response.dart';
import '../Home_screen/Recipes/recipes_screen.dart';
import '../Home_screen/Treats/model/bloc/treat_list_bloc.dart';
import '../Home_screen/Treats/model/entity/treat_list_request.dart';
import '../Home_screen/Treats/model/entity/vlog_list_reponse.dart';
import '../Home_screen/Treats/model/state/treat_list_state.dart';
import 'Controller/build_search_recipes.dart';
import 'Controller/search_open_container.dart';
import 'model/entity/profile_filter_response.dart';
import 'model/entity/suggestion_treat_model.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

int? allFilter;

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  TextEditingController searchController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  late AnimateIconController c1;
  SearchRecipeProvider searchRecipeProvider = SearchRecipeProvider();

  TabController? _tabController;

  List<int> dietSelectedValue = [];
  List<int> cuisinesSelectedValue = [];
  List<int> dishSelectedValue = [];
  List<String> modeSelectedValue = [];
  List<String> profileFilterValue = [];
  List<CityData> cityListMain = [];
  List<int> selectedCityList = [];
  List<SuggestionList> recipeSuggestion = [];
  List<SuggestionTreatList> treatSuggestion = [];
  List<String> treatSelectedValue = [];

  var selectedDate = "--select date--";

  int recipePageCount = 0;
  int eventPageCount = 0;
  int profilePageCount = 0;
  int treatPageCount = 0;

  RecipeListRequest recipeListRequest = RecipeListRequest();
  RecipeListBloc recipeListBloc = RecipeListBloc();
  int? totalRecipe;
  List<RecipeList> recipeListMain = [];

  final ScrollController _recipeScrollController = ScrollController();
  final ScrollController _eventScrollController = ScrollController();
  final ScrollController _profileScrollController = ScrollController();
  final ScrollController _treatScrollController = ScrollController();

  EventListBloc eventListBloc = EventListBloc();
  int? totalEvent;
  EventListRequest eventListRequest = EventListRequest();
  List<EventDataList> eventListMain = [];

  ProfileFilterBloc profileFilterBloc = ProfileFilterBloc();
  ProfileFilterRequest profileFilterRequest = ProfileFilterRequest();
  int? totalProfile;
  List<ProfileFilterData> profileData = [];

  TreatListBloc treatListBloc = TreatListBloc();
  TreatListRequest treatListRequest = TreatListRequest();
  List<TreatListData> treatListMain = [];
  int? totalTreat;

  ///Recipe Suggestion
  SuggestionRequest suggestionRequest = SuggestionRequest();
  RecipeSuggestionBloc recipeSuggestionBloc = RecipeSuggestionBloc();
  bool suggestion = false;
  String searchText = "";

  ///Event Suggestion
  EventSuggestionBloc eventSuggestionBloc = EventSuggestionBloc();

  ///Profile Suggestion
  ProfileSuggestionBloc profileSuggestionBloc = ProfileSuggestionBloc();

  ///Treat Suggestion
  TreatSuggestionBloc treatSuggestionBloc = TreatSuggestionBloc();

  final ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackBar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  ///Recipe Suggestion Request
  getRecipeSuggestion(String value) {
    suggestionRequest.search = value[value.length - 1] == " "
        ? value.substring(0, value.length - 1)
        : value;
    suggestionRequest.page = "1";
    suggestionRequest.limit = "25";
    recipeSuggestionBloc.recipeSuggestionDs(
        recipeSuggestionRequest: suggestionRequest);

    recipeSuggestionBlocListen();
  }

  ///Profile Suggestion Request
  getProfileSuggestion(String value) {
    suggestionRequest.search = value[value.length - 1] == " "
        ? value.substring(0, value.length - 1)
        : value;
    suggestionRequest.page = "1";
    suggestionRequest.limit = "25";
    profileSuggestionBloc.profileSuggestionDs(
        suggestionRequest: suggestionRequest);

    profileSuggestionBlocListen();
  }

  ///Event Suggestion Request
  getEventSuggestion(String value) {
    suggestionRequest.search = value[value.length - 1] == " "
        ? value.substring(0, value.length - 1)
        : value;
    suggestionRequest.page = "1";
    suggestionRequest.limit = "25";
    eventSuggestionBloc.eventSuggestionDs(suggestionRequest: suggestionRequest);

    eventSuggestionBlocListen();
  }

  ///Treats Suggestion Request
  getTreatsSuggestion(String value) {
    suggestionRequest.search = value[value.length - 1] == " "
        ? value.substring(0, value.length - 1)
        : value;
    suggestionRequest.page = "1";
    suggestionRequest.limit = "25";
    treatSuggestionBloc.treatSuggestionDs(
        recipeSuggestionRequest: suggestionRequest);

    treatSuggestionBlocListen();
  }

  ///Recipe Suggestion Listener
  recipeSuggestionBlocListen() {
    recipeSuggestionBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          recipeSuggestion = value.data!.data!;
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Event Suggestion Listener
  eventSuggestionBlocListen() {
    eventSuggestionBloc.eventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          recipeSuggestion = value.data!.data!;
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Profile Suggestion Listener
  profileSuggestionBlocListen() {
    profileSuggestionBloc.profileState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          recipeSuggestion = value.data!.data!;
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Treat Suggestion Listener
  treatSuggestionBlocListen() {
    treatSuggestionBloc.treatState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          treatSuggestion = value.data!.data!;
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getProfileData() {
    profilePageCount = profilePageCount + 1;
    profileFilterRequest.page = profilePageCount.toString();
    profileFilterRequest.limit = "15";
    profileFilterRequest.search = searchController.text;
    profileFilterRequest.mutualFollowing =
        profileFilterValue.contains("Mutual Follow/Following") == true
            ? "mutual_following"
            : null;
    profileFilterRequest.cuisinePreferences =
        profileFilterValue.contains("Similar Cuisine") == true
            ? "cuisine_preferences"
            : "";
    profileFilterRequest.dietPreference =
        profileFilterValue.contains("Similar Diet") == true
            ? "diet_preference"
            : "";
    profileFilterRequest.cityId =
        selectedCityList.isEmpty ? [] : selectedCityList;
    profileFilterBloc.profileFilterDs(
        profileFilterRequest: profileFilterRequest);
    profileFilterListener();
  }

  getTreatData() {
    treatPageCount = treatPageCount + 1;
    treatListRequest.treatList = treatSelectedValue;
    treatListRequest.page = treatPageCount.toString();
    treatListRequest.limit = "10";
    treatListRequest.search = searchController.text;
    treatListBloc.treatListDs(treatListRequest: treatListRequest);
    vlogListBlocListen();
  }

  getEventData() {
    eventPageCount = eventPageCount + 1;
    eventListRequest.limit = "10";
    eventListRequest.page = eventPageCount.toString();
    eventListRequest.order = eventSort == 0 ? "u2c" : "c2c";
    eventListRequest.search = searchController.text;
    eventListRequest.event_type =
        modeSelectedValue.isEmpty ? [] : modeSelectedValue;
    eventListRequest.eventList =
        startDateController.text.isNotEmpty ? "custom" : null;

    eventListRequest.strDate =
        satedDate(startDateController.text).replaceAll('-', "");
    eventListRequest.endDate =
        satedDate(endDateController.text).replaceAll('-', "");
    eventListBloc.eventListDs(eventListRequest: eventListRequest);
  }

  recipeListBlocListen() {
    recipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          // recipeListMain.clear();
          totalRecipe = value.data!.meta!.total!.toInt();
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (recipeListMain
                .every((element) => element.id != value.data!.data![i].id)) {
              recipeListMain.add(value.data!.data![i]);
            }
          }
          // setState(() {});
        } else {
          // APIMessageStringConstants.rowNotFound.showToast(context);
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  eventListenerListener() {
    eventListBloc.eventState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.data!.isNotEmpty) {
          // recipeListMain.clear();
          totalEvent = value.data!.data!.meta!.total!.toInt();
          for (int i = 0; i < value.data!.data!.data!.length; i++) {
            if (eventListMain.every(
                (element) => element.id != value.data!.data!.data![i].id)) {
              eventListMain.add(value.data!.data!.data![i]);
            }
          }
          setState(() {});
        } else {
          // APIMessageStringConstants.rowNotFound.showToast(context);
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  profileFilterListener() {
    profileFilterBloc.profileState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          totalProfile = value.data!.meta!.total!.toInt();
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (profileData
                .every((element) => element.id != value.data!.data![i].id)) {
              profileData.add(value.data!.data![i]);
            }
          }
          setState(() {});
        } else {
          //  APIMessageStringConstants.rowNotFound.showToast(context);
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  _recipeScrollListener() {
    if (_recipeScrollController.position.atEdge) {
      if (_recipeScrollController.position.pixels != 0) {
        if (searchRecipeProvider.searchRecipeList.length <
            searchRecipeProvider.totalProduct) {
          context.read<SearchRecipeProvider>().apiCall(
              cuisineType: [],
              dietCategory: [],
              dishType: [],
              recipeIngredientCount: null,
              recipeTab: [],
              order: 'reaction',
              orderDirection: 'c2u',
              cookingTime: null,
              search: "");
        }
      }
    }
  }

  /// treat listener
  vlogListBlocListen() {
    treatListBloc.treatState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          totalTreat = value.data!.meta!.total!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (treatListMain
                .every((element) => element.id != value.data!.data![i].id)) {
              treatListMain.add(value.data!.data![i]);
            }
          }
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

  _eventScrollListener() {
    if (_eventScrollController.position.atEdge) {
      if (_eventScrollController.position.pixels != 0) {
        if (eventListMain.length <
            (totalEvent == null ? 0 : int.parse(totalEvent.toString()))) {
          getEventData();
        }
      }
    }
  }

  _profileScrollListener() {
    if (_profileScrollController.position.atEdge) {
      if (_profileScrollController.position.pixels != 0) {
        if (profileData.length <
            (totalProfile == null ? 0 : int.parse(totalProfile.toString()))) {
          getProfileData();
        }
      }
    }
  }

  _treatScrollListener() {
    if (_treatScrollController.position.atEdge) {
      if (_treatScrollController.position.pixels != 0) {
        if (treatListMain.length <
            (totalTreat == null ? 0 : int.parse(totalTreat.toString()))) {
          getTreatData();
        }
      }
    }
  }

  getRecipeData() {
    ///------------------Search API will call and when user enter input----------------------------
    searchRecipeProvider.freshAPICalling(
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
        order: "reaction",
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
                    : null,
        search: searchController.text);

    ///---------------------------IsFilterApplied value update when api successfully call ---------------
    searchRecipeProvider.isFilterApplied = true;
    // recipePageCount = recipePageCount + 1;
    // recipeListRequest.page = recipePageCount.toString();
    // recipeListRequest.myRecipe = getUserToken() == "" ? "" : "RECIPE";
    // recipeListRequest.limit = "10";
    // recipeListRequest.order = "created_at";
    // recipeListRequest.recipeIngredientCount = ingredients == null
    //     ? null
    //     : ingredients == 0
    //     ? "5"
    //     : ingredients == 1
    //     ? "5-7"
    //     : "7+";
    // recipeListRequest.search = searchController.text;
    // recipeListRequest.cuisinesType = cuisinesSelectedValue;
    // recipeListRequest.diet_category = dietSelectedValue;
    // recipeListRequest.dishType = dishSelectedValue;
    // recipeListRequest.recipeTab = [];
    // recipeListRequest.orderDirection = sort == 0
    //     ? "desc"
    //     : sort == 1
    //     ? "asc"
    //     : sort == 2
    //     ? "desc"
    //     : "c2u";
    // recipeListRequest.cookingTime = cooking == 0
    //     ? "30"
    //     : cooking == 1
    //     ? "30-60"
    //     : cooking == 2
    //     ? "60+"
    //     : null;
    // recipeListRequest.myRecipe = "";
    // recipeListBloc.recipeListDS(recipeListRequest: recipeListRequest);
  }

  @override
  void initState() {
    cooking = null;
    ingredients = null;
    eventSort = null;
    getRecipeData();
    // getEventData();
    getProfileData();
    // getTreatData();
    filterCity("");
    recipeListBlocListen();
    eventListenerListener();

    ///---------Recipe Provider-------------
    searchRecipeProvider = context.read<SearchRecipeProvider>();

    ///If Want Auto Suggestion When Click on TextBox Then start This
    // getRecipeSuggestion(" ");
    _recipeScrollController.addListener(_recipeScrollListener);
    // _eventScrollController.addListener(_eventScrollListener);
    _profileScrollController.addListener(_profileScrollListener);
    // _treatScrollController.addListener(_treatScrollListener);
    c1 = AnimateIconController();
    _tabController = TabController(
        vsync: this,
        length: 3,
        initialIndex: 0,
        animationDuration: const Duration(milliseconds: 0));
    _tabController!.addListener(() {
      FocusManager.instance.primaryFocus!.unfocus();
      // searchController.text = "";
      if (_tabController!.index == 0) {
        recipePageCount = 0;
        // recipeListMain.clear();
        profilePageCount = 0;
        // profileData.clear();
        // eventPageCount = 0;
        // eventListMain.clear();
        // treatPageCount = 0;
        // treatListMain.clear();
        searchController.text = "";
        getRecipeData();
        getProfileData();
        // getEventData();
        // getTreatData();
      }
      if (_tabController!.index == 1) {
        suggestion = false;
        recipeSuggestion.clear();
        recipePageCount = 0;
        // recipeListMain.clear();
        searchController.text = "";
        getRecipeData();
      }
      if (_tabController!.index == 2) {
        profilePageCount = 0;
        // profileData.clear();
        getProfileData();
      }
      // if (_tabController!.index == 3) {
      //   eventPageCount = 0;
      //   // eventListMain.clear();
      //   getEventData();
      // }
      // if (_tabController!.index == 4) {
      //   treatPageCount = 0;
      //   // treatListMain.clear();
      //   getTreatData();
      // }
    });

    _tabController!.animation!.addListener(() {
      setState(() {
        print(
            '_tabcontroller.animation.value: ${_tabController!.animation!.value}');
      });
    });

    // _tabController!.animation!
    //   .addListener(() {
    //     setState(() {
    //     });
    //   });

    super.initState();
  }

  @override
  void dispose() {
    ///------------Search Screen Recipes Tab API Call When User Search specific recipe--------------
    if (searchRecipeProvider.isFilterApplied == true) {
      searchRecipeProvider.searchRecipeList.clear();
      searchRecipeProvider.pageCount = 0;
      searchRecipeProvider.apiCall(
          cuisineType: [],
          dietCategory: [],
          dishType: [],
          recipeIngredientCount: null,
          recipeTab: [],
          order: 'reaction',
          orderDirection: 'c2u',
          cookingTime: null,
          search: "");
      searchRecipeProvider.isFilterApplied = false;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return NotificationListener<UserScrollNotification>(
      onNotification: (notification) {
        // if (notification.direction == ScrollDirection.idle) {
        //   Provider.of<BottomNavigationController>(context, listen: false)
        //       .changeController(false);
        // }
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
      child: Stack(
        children: [
          Container(
            color: Colors.grey.shade200,
            child: Column(
              children: [
                SizedBox(
                  height: size.height * 0.1,
                  width: size.width,
                  child: LayoutBuilder(builder: (context, constraint) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: constraint.maxWidth * 0.8,
                          child: ClipRRect(
                            borderRadius: BorderRadius.vertical(
                                bottom:
                                    Radius.circular(constraint.maxHeight * 0.1),
                                top: Radius.circular(
                                    constraint.maxHeight * 0.1)),
                            child: TextField(
                              controller: searchController,
                              onTap: () {
                                setState(() {
                                  suggestion = true;
                                });
                              },
                              inputFormatters: [
                                NoLeadingSpaceFormatter(),
                                FilteringTextInputFormatter.deny(REGEX_EMOJI),
                              ],
                              style: ProfileConstraint.searchTextStyle(size),
                              autofocus: false,
                              cursorColor: Colors.black,
                              onChanged: (value) {
                                recipeSuggestion.clear();
                                treatSuggestion.clear();
                                if (_tabController!.index == 1) {
                                  if (value.isNotEmpty) {
                                    if (value[value.length - 1] == " ") {
                                      getRecipeSuggestion(value);
                                    }
                                  } else {}
                                }
                                if (_tabController!.index == 2) {
                                  if (value.isNotEmpty) {
                                    if (value[value.length - 1] == " ") {
                                      getProfileSuggestion(value);
                                    }
                                  } else {}
                                }
                                // if (_tabController!.index == 3) {
                                //   if (value.isNotEmpty) {
                                //     if (value[value.length - 1] == " ") {
                                //       getEventSuggestion(value);
                                //     }
                                //   } else {}
                                // }
                                // if (_tabController!.index == 4) {
                                //   if (value.isNotEmpty) {
                                //     if (value[value.length - 1] == " ") {
                                //       getTreatsSuggestion(value);
                                //     }
                                //   } else {}
                                // }
                                setState(() {});
                              },
                              onSubmitted: (value) {
                                if (_tabController!.index == 0) {
                                  recipePageCount = 0;
                                  recipeListMain.clear();
                                  profilePageCount = 0;
                                  profileData.clear();
                                  // eventPageCount = 0;
                                  // eventListMain.clear();
                                  // treatPageCount = 0;
                                  // treatListMain.clear();
                                  getRecipeData();
                                  getProfileData();
                                  // getEventData();
                                  // getTreatData();
                                  setState(() {});
                                }
                                if (_tabController!.index == 1) {
                                  FocusManager.instance.primaryFocus!.unfocus();
                                  suggestion = false;
                                  recipePageCount = 0;
                                  recipeListMain.clear();

                                  ///------------------GetRecipeData() function call and search API will call-------------
                                  getRecipeData();
                                }
                                if (_tabController!.index == 2) {
                                  FocusManager.instance.primaryFocus!.unfocus();
                                  suggestion = false;
                                  profilePageCount = 0;
                                  profileData.clear();
                                  getProfileData();
                                  setState(() {});
                                }
                                // if (_tabController!.index == 3) {
                                //   FocusManager.instance.primaryFocus!.unfocus();
                                //   suggestion = false;
                                //   eventPageCount = 0;
                                //   eventListMain.clear();
                                //   getEventData();
                                //   setState(() {});
                                // }
                                // if (_tabController!.index == 4) {
                                //   FocusManager.instance.primaryFocus!.unfocus();
                                //   suggestion = false;
                                //   treatPageCount = 0;
                                //   treatListMain.clear();
                                //   getTreatData();
                                //   setState(() {});
                                // }
                              },
                              decoration: InputDecoration(
                                  hintText: "Search",
                                  hintStyle:
                                      ProfileConstraint.searchHintTextStyle(
                                          size),
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    color: Colors.grey,
                                  ),
                                  // labelStyle:ProfileConstraint.searchHintTextStyle(size),
                                  prefixIconColor: Colors.grey,
                                  fillColor: Colors.white,
                                  filled: true,
                                  border: InputBorder.none),
                            ),
                          ),
                        ),
                        AnimateIcons(
                          startIcon: Icons.filter_alt_outlined,
                          endIcon: Icons.filter_alt_outlined,
                          onStartIconPress: () {
                            _tabController!.index == 0
                                ? modelAllView()
                                : _tabController!.index == 1
                                    ? modelRecipeView()
                                    // : _tabController!.index == 2
                                    //     ? modelProfileView()
                                    //     : _tabController!.index == 3
                                    //         ? modelEventView()
                                    // : treatFilterView();
                                    : modelProfileView();
                            return true;
                          },
                          onEndIconPress: () {
                            _tabController!.index == 0
                                ? modelAllView()
                                : _tabController!.index == 1
                                    ? modelRecipeView()
                                    // : _tabController!.index == 2
                                    //     ? modelProfileView()
                                    //     : _tabController!.index == 3
                                    //         ? modelEventView()
                                    // : treatFilterView();
                                    : modelProfileView();

                            return true;
                          },
                          controller: c1,
                          startIconColor: Colors.black,
                          endIconColor: Colors.black,
                          size: size.width * 0.08,
                        )
                      ],
                    );
                  }),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(size.width * 0.05),
                            topLeft: Radius.circular(size.width * 0.05))),
                    child: totalRecipe == null &&
                            totalEvent == null &&
                            totalProfile == null &&
                            totalTreat == null
                        ? ListView.separated(
                            itemCount: 5,
                            shrinkWrap: true,
                            itemBuilder: (context, index) =>
                                const NewsCardSkelton(),
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: defaultPadding),
                          )
                        : Column(
                            children: [
                              SizedBox(
                                height: size.height * 0.05,
                                child: TabBar(
                                  controller: _tabController!,
                                  labelStyle: TextStyle(
                                      fontSize: size.width * 0.04,
                                      fontFamily: AppFont.latoRegular,
                                      fontWeight: FontWeight.bold),
                                  indicatorColor: AppColors.appRedColor,
                                  labelColor: Colors.black,
                                  indicatorWeight: 0.01,
                                  indicatorSize: TabBarIndicatorSize.label,
                                  isScrollable: false,
                                  tabs: [
                                    ///All
                                    Text(
                                      StringConstraint.all,
                                      style: TextStyle(
                                          fontSize: size.width * 0.045,
                                          color: _tabController!.index == 0
                                              ? Colors.black
                                              : Colors.black38,
                                          fontWeight: _tabController!.index == 0
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                          fontFamily: AppFont.latoRegular,
                                          decoration: _tabController!.index == 0
                                              ? TextDecoration.underline
                                              : TextDecoration.none,
                                          decorationThickness: 2,
                                          decorationColor:
                                              AppColors.primaryColor),
                                    ),

                                    ///Recipe
                                    Text(
                                      StringConstraint.recipes,
                                      style: TextStyle(
                                          fontSize: size.width * 0.045,
                                          color: _tabController!.index == 1
                                              ? Colors.black
                                              : Colors.black38,
                                          fontWeight: _tabController!.index == 1
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                          fontFamily: AppFont.latoRegular,
                                          decoration: _tabController!.index == 1
                                              ? TextDecoration.underline
                                              : TextDecoration.none,
                                          decorationThickness: 2,
                                          decorationColor:
                                              AppColors.primaryColor),
                                    ),

                                    ///Profile
                                    Text(
                                      StringConstraint.profiles,
                                      style: TextStyle(
                                          fontSize: size.width * 0.045,
                                          color: _tabController!.index == 2
                                              ? Colors.black
                                              : Colors.black38,
                                          fontWeight: _tabController!.index == 2
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                          fontFamily: AppFont.latoRegular,
                                          decoration: _tabController!.index == 2
                                              ? TextDecoration.underline
                                              : TextDecoration.none,
                                          decorationThickness: 2,
                                          decorationColor:
                                              AppColors.primaryColor),
                                    ),

                                    ///Event
                                    // Text(
                                    //   StringConstraint.events,
                                    //   style: TextStyle(
                                    //       fontSize: size.width * 0.045,
                                    //       color: _tabController!.index == 3
                                    //           ? Colors.black
                                    //           : Colors.black38,
                                    //       fontWeight: _tabController!.index == 3
                                    //           ? FontWeight.w600
                                    //           : FontWeight.w500,
                                    //       fontFamily: AppFont.latoRegular,
                                    //       decoration: _tabController!.index == 3
                                    //           ? TextDecoration.underline
                                    //           : TextDecoration.none,
                                    //       decorationThickness: 2,
                                    //       decorationColor:
                                    //           AppColors.primaryColor),
                                    // ),
                                    //
                                    // ///Treat
                                    // Text(
                                    //   StringConstraint.treats,
                                    //   style: TextStyle(
                                    //       fontSize: size.width * 0.045,
                                    //       color: _tabController!.index == 4
                                    //           ? Colors.black
                                    //           : Colors.black38,
                                    //       fontWeight: _tabController!.index == 4
                                    //           ? FontWeight.w600
                                    //           : FontWeight.w500,
                                    //       fontFamily: AppFont.latoRegular,
                                    //       decoration: _tabController!.index == 4
                                    //           ? TextDecoration.underline
                                    //           : TextDecoration.none,
                                    //       decorationThickness: 2,
                                    //       decorationColor:
                                    //           AppColors.primaryColor),
                                    // ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: TabBarView(
                                  controller: _tabController,
                                  physics: const ClampingScrollPhysics(),
                                  children: [
                                    // BuildSearchAll(
                                    //     size: size,
                                    //     recipeList: recipeListMain,
                                    //     eventSearch: eventListMain,
                                    //     profileData: profileData),

                                    ///All
                                    SingleChildScrollView(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.02),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              StringConstraint.recipes,
                                              style: TextStyle(
                                                  fontSize: size.width * 0.045,
                                                  fontFamily:
                                                      AppFont.latoRegular,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            _showRecipe(size),
                                            Text(
                                              StringConstraint.profiles,
                                              style: TextStyle(
                                                  fontSize: size.width * 0.045,
                                                  fontFamily:
                                                      AppFont.latoRegular,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            _profileMainWidget(size),
                                            // Text(
                                            //   StringConstraint.events,
                                            //   style: TextStyle(
                                            //       fontSize: size.width * 0.045,
                                            //       fontFamily:
                                            //           AppFont.latoRegular,
                                            //       fontWeight: FontWeight.bold),
                                            // ),
                                            // _eventMainWidget(size),
                                            // Text(
                                            //   "Treats",
                                            //   style: TextStyle(
                                            //       fontSize: size.width * 0.045,
                                            //       fontFamily:
                                            //           AppFont.latoRegular,
                                            //       fontWeight: FontWeight.bold),
                                            // ),
                                            // _treatMainWidget(size),
                                          ],
                                        ),
                                      ),
                                    ),

                                    /// Recipe Tab View

                                    SingleChildScrollView(
                                      controller: _recipeScrollController,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.02),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              StringConstraint.recipes,
                                              style: TextStyle(
                                                  fontSize: size.width * 0.045,
                                                  fontFamily:
                                                      AppFont.latoRegular,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            _showRecipe(size),
                                          ],
                                        ),
                                      ),
                                    ),

                                    /// Profile Tab View
                                    SingleChildScrollView(
                                      controller: _profileScrollController,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.02),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              StringConstraint.profiles,
                                              style: TextStyle(
                                                  fontSize: size.width * 0.045,
                                                  fontFamily:
                                                      AppFont.latoRegular,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            _profileMainWidget(size)
                                          ],
                                        ),
                                      ),
                                    ),

                                    // /// Event Tab View
                                    // SingleChildScrollView(
                                    //   controller: _eventScrollController,
                                    //   child: Padding(
                                    //     padding: EdgeInsets.symmetric(
                                    //         horizontal: size.width * 0.02),
                                    //     child: Column(
                                    //       crossAxisAlignment:
                                    //           CrossAxisAlignment.start,
                                    //       children: [
                                    //         Text(
                                    //           StringConstraint.events,
                                    //           style: TextStyle(
                                    //               fontSize: size.width * 0.045,
                                    //               fontFamily:
                                    //                   AppFont.latoRegular,
                                    //               fontWeight: FontWeight.bold),
                                    //         ),
                                    //         _eventMainWidget(size),
                                    //       ],
                                    //     ),
                                    //   ),
                                    // ),
                                    //
                                    // /// Treat Tab View
                                    // SingleChildScrollView(
                                    //   controller: _treatScrollController,
                                    //   child: Padding(
                                    //     padding: EdgeInsets.symmetric(
                                    //         horizontal: size.width * 0.02),
                                    //     child: Column(
                                    //       crossAxisAlignment:
                                    //           CrossAxisAlignment.start,
                                    //       children: [
                                    //         Text(
                                    //           "Treats",
                                    //           style: TextStyle(
                                    //               fontSize: size.width * 0.045,
                                    //               fontFamily:
                                    //                   AppFont.latoRegular,
                                    //               fontWeight: FontWeight.bold),
                                    //         ),
                                    //         _treatMainWidget(size),
                                    //       ],
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),

          // _tabController!.index == 1 && suggestion == true
          //     ? _suggestionWidget(size)
          //     : SizedBox.shrink()

          _tabController!.index == 0
              ? const SizedBox.shrink()
              // : _tabController!.index == 4 && suggestion == true
              //     ? treatSuggestionWidget(size, false)
              : suggestion == false
                  ? const SizedBox.shrink()
                  : _suggestionWidget(size),
        ],
      ),
    );
  }

  Widget _suggestionWidget(Size size) => StreamBuilder<RecipeSuggestionState>(
      stream: recipeSuggestionBloc.recipeState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return suggestionWidget(size, true);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return suggestionWidget(size, false);
        }
        if (snapshot.data?.isError() ?? false) {
          return suggestionWidget(size, false);
        }
        return suggestionWidget(size, false);
      });

  Widget suggestionWidget(Size size, bool val) {
    return InkWell(
      onTap: () {
        setState(() {
          suggestion = false;
          recipeSuggestion.clear();
          FocusManager.instance.primaryFocus!.unfocus();
        });
      },
      child: Padding(
        padding: EdgeInsets.only(left: size.width * 0.025),
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.08,
            ),
            recipeSuggestion.isEmpty
                ? const SizedBox.shrink()
                : Container(
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black38,
                            blurRadius: 5.0,
                          ),
                        ],
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    // color: AppColors.lightRed,
                    height: recipeSuggestion.isEmpty
                        ? size.height * 0.2
                        : size.height * 0.3,
                    width: size.width * 0.78,
                    child: val == true
                        ? CustomLoader(size: size.width * 0.02)
                        : val == false && recipeSuggestion.isEmpty
                            ? NoDataFound(size: size)
                            : ListView.separated(
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemCount: recipeSuggestion.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      FocusManager.instance.primaryFocus!
                                          .unfocus();

                                      // setState((){
                                      suggestion = false;
                                      searchController = TextEditingController(
                                          text: recipeSuggestion[index]
                                              .name
                                              .toString());
                                      if (_tabController!.index == 1) {
                                        recipePageCount = 0;
                                        recipeListMain.clear();
                                        getRecipeData();
                                        getRecipeSuggestion(
                                            recipeSuggestion[index]
                                                .name
                                                .toString());
                                      }
                                      if (_tabController!.index == 2) {
                                        profilePageCount = 0;
                                        profileData.clear();
                                        getProfileData();
                                        getProfileSuggestion(
                                            recipeSuggestion[index]
                                                .name
                                                .toString());
                                      }
                                      // if (_tabController!.index == 3) {
                                      //   eventPageCount = 0;
                                      //   eventListMain.clear();
                                      //   getEventData();
                                      //   getProfileSuggestion(
                                      //       recipeSuggestion[index]
                                      //           .name
                                      //           .toString());
                                      // }
                                      recipeSuggestion.clear();

                                      setState(() {});
                                      // });
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          top: size.height * 0.015,
                                          left: size.height * 0.01,
                                          bottom: size.height * 0.013),
                                      child: SubstringHighlight(
                                        text: recipeSuggestion[index]
                                            .name
                                            .toString(),
                                        textStyle: ProfileConstraint
                                            .textFieldHintTextStyle(size),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        caseSensitive: false,
                                        textStyleHighlight: ProfileConstraint
                                            .textFieldTextStyle(size),
                                        term: searchController.text,
                                      ),
                                      // Text(
                                      //     recipeSuggestion[index].name.toString(),
                                      //     style: ProfileConstraint.textFieldTextStyle(size),
                                      // ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, int index) {
                                  return Container(
                                    height: 1,
                                    color: Colors.black26,
                                  );
                                },
                              ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget treatSuggestionWidget(Size size, bool val) {
    return InkWell(
      onTap: () {
        setState(() {
          suggestion = false;
          treatSuggestion.clear();
          FocusManager.instance.primaryFocus!.unfocus();
        });
      },
      child: Padding(
        padding: EdgeInsets.only(left: size.width * 0.025),
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.08,
            ),
            treatSuggestion.isEmpty
                ? const SizedBox.shrink()
                : Container(
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black38,
                            blurRadius: 5.0,
                          ),
                        ],
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    // color: AppColors.lightRed,
                    height: treatSuggestion.isEmpty
                        ? size.height * 0.2
                        : size.height * 0.3,
                    width: size.width * 0.78,
                    child: val == true
                        ? CustomLoader(size: size.width * 0.02)
                        : val == false && treatSuggestion.isEmpty
                            ? NoDataFound(size: size)
                            : ListView.separated(
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemCount: treatSuggestion.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      FocusManager.instance.primaryFocus!
                                          .unfocus();
                                      suggestion = false;
                                      searchController = TextEditingController(
                                          text: treatSuggestion[index]
                                              .name
                                              .toString());

                                      treatPageCount = 0;
                                      treatListMain.clear();
                                      getTreatData();
                                      getTreatsSuggestion(
                                          recipeSuggestion[index]
                                              .name
                                              .toString());
                                      treatSuggestion.clear();
                                      setState(() {});
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          top: size.height * 0.015,
                                          left: size.height * 0.01,
                                          bottom: size.height * 0.013),
                                      child: SubstringHighlight(
                                        text: treatSuggestion[index]
                                            .name
                                            .toString(),
                                        textStyle: ProfileConstraint
                                            .textFieldHintTextStyle(size),
                                        caseSensitive: false,
                                        textStyleHighlight: ProfileConstraint
                                            .textFieldTextStyle(size),
                                        term: searchController.text,
                                      ),
                                      // Text(
                                      //     recipeSuggestion[index].name.toString(),
                                      //     style: ProfileConstraint.textFieldTextStyle(size),
                                      // ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, int index) {
                                  return Container(
                                    height: 1,
                                    color: Colors.black26,
                                  );
                                },
                              ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _treatMainWidget(Size size) => StreamBuilder<treatListState>(
      stream: treatListBloc.treatState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return treatListMain.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : treatMainWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return treatMainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return treatListMain.isEmpty
              ? CustomLoader(size: size.width * 0.2)
              : const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return treatMainWidget(size);
      });

  Widget treatMainWidget(Size size) {
    return treatListMain.isEmpty
        ? const Center(
            child: NoDataFoundColumn(text: StringConstraint.noDataFound))
        : ListView.builder(
            padding: const EdgeInsets.all(0),
            shrinkWrap: true,
            physics: _tabController!.index == 0
                ? const NeverScrollableScrollPhysics()
                : const PageScrollPhysics(),
            itemCount: _tabController!.index == 0 && treatListMain.length > 4
                ? 4
                : treatListMain.length,
            itemBuilder: (context, index) {
              return SearchOpenContainerWrapper(
                path: "Treats",
                transitionType: _transitionType,
                closedBuilder: (BuildContext _, VoidCallback openContainer) {
                  return BuildSearchTreat(
                    openContainer: openContainer,
                    treatListList: treatListMain[index],
                    size: size,
                  );
                },
                treatId: treatListMain[index].id.toString(),
                treatName: treatListMain[index].title.toString(),
                onClosed: _showMarkedAsDoneSnackBar,
              );
            });
  }

  Widget _eventMainWidget(Size size) => StreamBuilder<EventListState>(
      stream: eventListBloc.eventState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return eventListMain.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : eventMainWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return eventMainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return eventListMain.isEmpty
              ? CustomLoader(size: size.width * 0.2)
              : const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return eventMainWidget(size);
      });

  Widget eventMainWidget(Size size) {
    return eventListMain.isEmpty
        ? const Center(
            child: NoDataFoundColumn(text: StringConstraint.noDataFound))
        : ListView.builder(
            padding: const EdgeInsets.all(0),
            shrinkWrap: true,
            physics: _tabController!.index == 0
                ? const NeverScrollableScrollPhysics()
                : const PageScrollPhysics(),
            itemCount: _tabController!.index == 0 && eventListMain.length > 4
                ? 4
                : eventListMain.length,
            itemBuilder: (context, index) {
              return SearchOpenContainerWrapper(
                path: "Events",
                transitionType: _transitionType,
                closedBuilder: (BuildContext _, VoidCallback openContainer) {
                  return BuildSearchEvents(
                    openContainer: openContainer,
                    eventSearch: eventListMain[index],
                    size: size,
                  );
                },

                onClosed: _showMarkedAsDoneSnackBar,
                // type: eventListMain[index].recipeType.toString(),
                slug: eventListMain[index].slug.toString(),
                eventTitle: eventListMain[index].name.toString(),
              );
            });
  }

  Widget _profileMainWidget(Size size) => StreamBuilder<ProfileFilterState>(
      stream: profileFilterBloc.profileState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return profileData.isEmpty
              ? ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const NewsCardSkelton(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: defaultPadding),
                )
              : profileMainWidget(size, true);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return profileMainWidget(size, false);
        }
        if (snapshot.data?.isError() ?? false) {
          return profileData.isEmpty
              ? const Center(
                  child: NoDataFoundColumn(text: StringConstraint.noDataFound))
              : const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return profileMainWidget(size, false);
      });

  Widget profileMainWidget(Size size, bool loader) {
    return profileData.isEmpty
        ? const Center(
            child: NoDataFoundColumn(text: StringConstraint.noDataFound))
        : Column(
            children: [
              ListView.builder(
                padding: const EdgeInsets.all(0),
                shrinkWrap: true,
                physics: _tabController!.index == 0
                    ? const NeverScrollableScrollPhysics()
                    : const PageScrollPhysics(),
                itemCount: _tabController!.index == 0 && profileData.length > 4
                    ? 4
                    : profileData.length,
                itemBuilder: (context, index) {
                  return SearchOpenContainerWrapper(
                    path: "Profile",
                    transitionType: _transitionType,
                    closedBuilder:
                        (BuildContext _, VoidCallback openContainer) {
                      return BuildSearchProfiles(
                          openContainer: openContainer,
                          size: size,
                          profileSearch: profileData[index]);
                    },
                    profileId: profileData[index].id.toString(),
                    profileName: profileData[index].name.toString(),
                    type: "Search",
                    onClosed: _showMarkedAsDoneSnackBar,
                  );
                },
              ),
              loader == true
                  ? CustomLoader(size: size.width * 0.15)
                  : _tabController!.index == 0
                      ? Container()
                      : profileData.length == totalProfile
                          ? Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.03),
                              child: Text(
                                "No More Data",
                                style: TextStyle(
                                  fontFamily: AppFont.latoSemiBold,
                                ),
                              ),
                            )
                          : Container()
            ],
          );
  }

  Widget _showRecipe(Size size) {
    return searchRecipeProvider.isLoading == true &&
            searchRecipeProvider.searchRecipeList.isEmpty
        ? ListView.separated(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) => const NewsCardSkelton(),
            separatorBuilder: (context, index) =>
                const SizedBox(height: defaultPadding),
          )
        : searchRecipeProvider.searchRecipeList.isEmpty
            ? const Center(
                child: NoDataFoundColumn(text: StringConstraint.noDataFound))
            : showRecipe(size, true);

    // if (snapshot.data?.isLoading() ?? false) {
    //
    // }
    // if (snapshot.data?.isCompleted() ?? false) {
    //   return showRecipe(size, false);
    // }
    // if (snapshot.data?.isError() ?? false) {
    //   return recipeListMain.isEmpty
    //       ? CustomLoader(size: size.width * 0.2)
    //       : const NoDataFoundColumn(text: StringConstraint.noDataFound);
    // }
    // return CustomLoader(size: size.width * 0.2);
  }

  Widget showRecipe(Size size, bool loader) {
    return Column(
      children: [
        ListView.builder(
            padding: const EdgeInsets.all(0),
            shrinkWrap: true,
            physics: _tabController!.index == 0
                ? const NeverScrollableScrollPhysics()
                : const PageScrollPhysics(),
            itemCount: _tabController!.index == 0 &&
                    Provider.of<SearchRecipeProvider>(context, listen: true)
                            .searchRecipeList
                            .length >
                        4
                ? 4
                : Provider.of<SearchRecipeProvider>(context, listen: true)
                    .searchRecipeList
                    .length,
            itemBuilder: (context, index) {
              return SearchOpenContainerWrapper(
                path: "Recipe",
                transitionType: _transitionType,
                closedBuilder: (BuildContext _, VoidCallback openContainer) {
                  return BuildSearchRecipes(
                    openContainer: openContainer,
                    recipeList: searchRecipeProvider.searchRecipeList[index],
                    size: size,
                  );
                },
                onClosed: _showMarkedAsDoneSnackBar,
                type: searchRecipeProvider.searchRecipeList[index].recipeType
                    .toString(),
                recipeName: searchRecipeProvider.searchRecipeList[index].name
                    .toString(),
                recipeId:
                    searchRecipeProvider.searchRecipeList[index].id.toString(),
              );
            }),
        _tabController!.index == 0
            ? Container()
            : searchRecipeProvider.totalProduct ==
                    searchRecipeProvider.searchRecipeList.length
                ? Container()
                : CustomLoader(size: size.width * 0.15)
      ],
    );
  }

  ///Model Bottom Sheet All View
  modelAllView() {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.35,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BottomSheetHeader(
                    size: size,
                    onTap: () {
                      searchController = TextEditingController(text: "");
                      Navigator.pop(context);
                    },
                    onFilterTapped: () {
                      ///Recipe
                      recipeListMain.clear();
                      cooking = null;
                      ingredients = null;
                      sort = null;
                      cuisinesSelectedValue.clear();
                      dietSelectedValue.clear();
                      dishSelectedValue.clear();
                      recipePageCount = 0;
                      searchController = TextEditingController(text: "");
                      getRecipeData();

                      ///Profile
                      profileData.clear();
                      profilePageCount = 0;
                      profileFilterValue.clear();
                      selectedCityList.clear();
                      getProfileData();

                      // ///Events
                      // eventListMain.clear();
                      // eventPageCount = 0;
                      // startDateController = TextEditingController(text: "");
                      // endDateController = TextEditingController(text: "");
                      // modeSelectedValue.clear();
                      // eventSort = null;
                      // getEventData();
                      // Navigator.pop(context);
                    },
                    text: "${StringConstraint.all} ${StringConstraint.filter}",
                    showFilterIcon: true,
                  ),
                  Container(
                      height: size.height * 0.18,
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10))),
                      child: EventAllFilter(
                        size: size,
                        list: StringListConstraint.allFilterValues,
                      )),
                  buildButton(
                    size: size,
                    fontSize: 0.05,
                    heightSize: 0.06,
                    widthSize: 0.9,
                    text: StringConstraint.apply,
                    onTap: () {
                      setState(() {
                        if (allFilter == 0) {
                          _tabController!.index = 1;
                          Navigator.pop(context);
                          modelRecipeView();
                        }
                        if (allFilter == 1) {
                          _tabController!.index = 2;
                          Navigator.pop(context);
                          modelProfileView();
                        }
                        // if (allFilter == 2) {
                        //   _tabController!.index = 3;
                        //   Navigator.pop(context);
                        //   modelEventView();
                        // }
                      });
                    },
                  ),
                ],
              ),
            );
          });
        });
  }

  /// Model Bottom Sheet Recipe View
  modelRecipeView() {
    int selectedFilter = 0;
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
                children: [
                  BottomSheetHeader(
                    size: size,
                    onTap: () {
                      Navigator.pop(context);
                    },
                    onFilterTapped: () {
                      // recipeListMain.clear();
                      cooking = null;
                      ingredients = null;
                      sort = null;
                      cuisinesSelectedValue.clear();
                      dietSelectedValue.clear();
                      dishSelectedValue.clear();
                      recipePageCount = 0;
                      searchController = TextEditingController(text: "");
                      // getRecipeData();
                      Navigator.pop(context);
                    },
                    text: StringConstraint.recipesFilter,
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
                                            fontWeight: selectedFilter == index
                                                ? FontWeight.w600
                                                : FontWeight.w500,
                                            decoration: selectedFilter == index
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
                                  selectedList: dietSelectedValue)
                              : selectedFilter == 1
                                  ? CuisinesTypeFilter(
                                      size: size,
                                      list: StringListConstraint.cuisinesType,
                                      selectedList: cuisinesSelectedValue)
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
                                                  selectedList:
                                                      dishSelectedValue)
                                              : SortFilter(
                                                  size: size,
                                                  list: StringListConstraint
                                                      .sortRecipe),
                        ),
                      ),
                    ],
                  ),
                  buildButton(
                    size: size,
                    fontSize: 0.05,
                    heightSize: 0.06,
                    widthSize: 0.9,
                    text: StringConstraint.apply,
                    onTap: () {
                      searchRecipeProvider.isFilterApplied = true;
                      searchRecipeProvider.isFilterApplied = true;

                      ///------------Search screen filter API call and according that data will display---------
                      recipeListMain.clear();
                      recipePageCount = 0;
                      context.read<SearchRecipeProvider>().freshAPICalling(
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
                                      : null,
                          search: "");
                      // getRecipeData();
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          });
        });
  }

  ///model Bottom Sheet Profiles View
  modelProfileView() {
    int selectedFilter = 0;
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
                children: [
                  BottomSheetHeader(
                    size: size,
                    onTap: () {
                      Navigator.pop(context);
                    },
                    onFilterTapped: () {
                      profileData.clear();
                      profilePageCount = 0;
                      profileFilterValue.clear();
                      selectedCityList.clear();
                      searchController = TextEditingController(text: "");
                      Navigator.pop(context);
                      getProfileData();
                    },
                    text:
                        "${StringConstraint.profile} ${StringConstraint.filter}",
                    showFilterIcon: true,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: size.width * 0.3,
                        height: size.height * 0.55,
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: size.width * 0.02),
                              child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: StringListConstraint
                                      .profilesFilterList.length,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: () {
                                        setState(() {
                                          selectedFilter = index;
                                        });
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.01,
                                            vertical: size.height * 0.01),
                                        child: Text(
                                          StringListConstraint
                                              .profilesFilterList[index],
                                          textAlign: TextAlign.justify,
                                          style: TextStyle(
                                              fontSize: size.width * 0.04,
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
                                              decorationThickness: 2),
                                        ),
                                      ),
                                    );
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
                                ? SubListType(
                                    size: size,
                                    list: StringListConstraint
                                        .filterProfileValues,
                                    selectedList: profileFilterValue)
                                : Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.02),
                                    child: Column(
                                      children: [
                                        TextField(
                                          style: TextStyle(
                                              fontFamily: AppFont.latoRegular),
                                          cursorColor: Colors.black,
                                          onChanged: (value) {
                                            filterCity(value);
                                          },
                                          controller: cityController,
                                          decoration: InputDecoration(
                                            prefixIcon: const Icon(
                                              Icons.search,
                                              color: Colors.grey,
                                            ),
                                            prefixIconColor: Colors.grey,
                                            hintText: "Eg. Ahmedabad",
                                            hintStyle: TextStyle(
                                                fontFamily:
                                                    AppFont.latoRegular),
                                            focusedBorder:
                                                const UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.grey),
                                            ),
                                          ),
                                        ),
                                        Flexible(
                                          child: cityListMain.isEmpty
                                              ? const NoDataFoundColumn(
                                                  text: StringConstraint
                                                      .noDataFound)
                                              : ListView.builder(
                                                  shrinkWrap: true,
                                                  physics:
                                                      const PageScrollPhysics(),
                                                  itemCount:
                                                      cityListMain.length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    return Row(
                                                      children: [
                                                        SizedBox(
                                                          height: size.height *
                                                              0.045,
                                                          child: Checkbox(
                                                            activeColor:
                                                                AppColors
                                                                    .appRedColor,
                                                            value: selectedCityList
                                                                        .contains(
                                                                            cityListMain[index].id) ==
                                                                    true
                                                                ? true
                                                                : false,
                                                            onChanged:
                                                                (bool? val) {
                                                              setState(() {
                                                                if (val ==
                                                                    true) {
                                                                  selectedCityList.add(
                                                                      cityListMain[
                                                                              index]
                                                                          .id!);
                                                                }
                                                                if (val ==
                                                                    false) {
                                                                  selectedCityList.remove(
                                                                      cityListMain[
                                                                              index]
                                                                          .id!);
                                                                }
                                                                // widget.selectedList[index];
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            setState(() {
                                                              if ((selectedCityList
                                                                              .contains(cityListMain[index].id) ==
                                                                          true
                                                                      ? true
                                                                      : false) ==
                                                                  false) {
                                                                selectedCityList.add(
                                                                    cityListMain[
                                                                            index]
                                                                        .id!);
                                                              } else {
                                                                selectedCityList.remove(
                                                                    cityListMain[
                                                                            index]
                                                                        .id!);
                                                              }
                                                            });
                                                          },
                                                          child: Text(
                                                            cityListMain[index]
                                                                .name
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  size.width *
                                                                      0.04,
                                                              fontFamily: AppFont
                                                                  .latoRegular,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                        )
                                                      ],
                                                    );
                                                  }),
                                        )
                                      ],
                                    ),
                                  )),
                      )
                    ],
                  ),
                  buildButton(
                    size: size,
                    fontSize: 0.05,
                    heightSize: 0.06,
                    widthSize: 0.9,
                    text: StringConstraint.apply,
                    onTap: () {
                      setState(() {
                        profilePageCount = 0;
                        profileData.clear();
                        searchController = TextEditingController(text: "");
                        getProfileData();
                      });
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          });
        });
  }

  // /// Model Bottom Sheet Event View
  // modelEventView() {
  //   int selectedFilter = 0;
  //   return showModalBottomSheet(
  //       backgroundColor: Colors.transparent,
  //       context: context,
  //       isScrollControlled: true,
  //       builder: (context) {
  //         Size size = MediaQuery.of(context).size;
  //         return StatefulBuilder(
  //             builder: (BuildContext context, StateSetter setState) {
  //           return Container(
  //             height: size.height * 0.72,
  //             decoration: BoxDecoration(
  //                 color: Colors.grey.shade200,
  //                 borderRadius: const BorderRadius.only(
  //                     topRight: Radius.circular(15),
  //                     topLeft: Radius.circular(15))),
  //             child: Column(
  //               children: [
  //                 BottomSheetHeader(
  //                   size: size,
  //                   onTap: () {
  //                     Navigator.pop(context);
  //                   },
  //                   onFilterTapped: () {
  //                     eventListMain.clear();
  //                     eventPageCount = 0;
  //                     startDateController = TextEditingController(text: "");
  //                     endDateController = TextEditingController(text: "");
  //                     searchController = TextEditingController(text: "");
  //                     modeSelectedValue.clear();
  //                     eventSort = null;
  //                     Navigator.pop(context);
  //                     getEventData();
  //                   },
  //                   text: StringConstraint.eventFilter,
  //                   showFilterIcon: true,
  //                 ),
  //                 Row(
  //                   children: [
  //                     SizedBox(
  //                       width: size.width * 0.3,
  //                       height: size.height * 0.55,
  //                       child: Column(
  //                         children: [
  //                           Padding(
  //                             padding: EdgeInsets.only(left: size.width * 0.02),
  //                             child: ListView.builder(
  //                                 physics: const NeverScrollableScrollPhysics(),
  //                                 shrinkWrap: true,
  //                                 itemCount: StringListConstraint
  //                                     .eventMainFilterList.length,
  //                                 itemBuilder: (context, index) {
  //                                   return InkWell(
  //                                     onTap: () {
  //                                       setState(() {
  //                                         selectedFilter = index;
  //                                       });
  //                                     },
  //                                     child: Padding(
  //                                       padding: EdgeInsets.symmetric(
  //                                           horizontal: size.width * 0.01,
  //                                           vertical: size.height * 0.01),
  //                                       child: Text(
  //                                         StringListConstraint
  //                                             .eventMainFilterList[index],
  //                                         textAlign: TextAlign.justify,
  //                                         style: TextStyle(
  //                                             fontSize: size.width * 0.04,
  //                                             fontFamily: AppFont.latoRegular,
  //                                             fontWeight:
  //                                                 selectedFilter == index
  //                                                     ? FontWeight.w600
  //                                                     : FontWeight.w500,
  //                                             decoration:
  //                                                 selectedFilter == index
  //                                                     ? TextDecoration.underline
  //                                                     : TextDecoration.none,
  //                                             decorationColor:
  //                                                 selectedFilter == index
  //                                                     ? AppColors.appRedColor
  //                                                     : Colors.transparent,
  //                                             decorationThickness: 2),
  //                                       ),
  //                                     ),
  //                                   );
  //                                 }),
  //                           )
  //                         ],
  //                       ),
  //                     ),
  //                     Expanded(
  //                       child: Container(
  //                           width: size.width * 0.7,
  //                           height: size.height * 0.55,
  //                           decoration: const BoxDecoration(
  //                               color: Colors.white,
  //                               borderRadius: BorderRadius.only(
  //                                   topLeft: Radius.circular(10),
  //                                   topRight: Radius.circular(10))),
  //                           child: selectedFilter == 0
  //                               ? ModeFilter(
  //                                   size: size,
  //                                   list: StringListConstraint.modeFilter,
  //                                   selectedList: modeSelectedValue)
  //                               : selectedFilter == 1
  //                                   ? Column(
  //                                       children: [
  //                                         Padding(
  //                                           padding: EdgeInsets.symmetric(
  //                                               horizontal: size.width * 0.03,
  //                                               vertical: size.height * 0.02),
  //                                           child: TextField(
  //                                             onTap: () {
  //                                               _selectDate(context);
  //                                             },
  //                                             style: TextStyle(
  //                                                 fontFamily:
  //                                                     AppFont.latoRegular,
  //                                                 color: Colors.black),
  //                                             readOnly: true,
  //                                             // cursorColor: AppColors.appbarColor,
  //                                             controller: startDateController,
  //                                             decoration: InputDecoration(
  //                                               labelText: "Start Date",
  //                                               labelStyle: ProfileConstraint
  //                                                   .searchHintTextStyle(size),
  //                                               prefixIcon: const Icon(
  //                                                 Icons.date_range,
  //                                                 color: Colors.black54,
  //                                               ),
  //                                               border: InputBorder.none,
  //                                               contentPadding:
  //                                                   const EdgeInsets.fromLTRB(
  //                                                       14, 0, 14, 14),
  //                                             ),
  //                                           ),
  //                                         ),
  //                                         Padding(
  //                                           padding: EdgeInsets.symmetric(
  //                                               horizontal: size.width * 0.03),
  //                                           child: TextField(
  //                                             onTap: () {
  //                                               if (startDateController
  //                                                   .text.isNotEmpty) {
  //                                                 _endDate(context);
  //                                               } else {
  //                                                 "Select a Start Date"
  //                                                     .showToast(context);
  //                                                 FocusManager
  //                                                     .instance.primaryFocus
  //                                                     ?.unfocus();
  //                                               }
  //                                             },
  //                                             style: TextStyle(
  //                                                 fontFamily:
  //                                                     AppFont.latoRegular,
  //                                                 color: Colors.black),
  //                                             readOnly: true,
  //                                             controller: endDateController,
  //                                             decoration: InputDecoration(
  //                                               labelText: "End Date",
  //                                               labelStyle: ProfileConstraint
  //                                                   .searchHintTextStyle(size),
  //                                               prefixIcon: const Icon(
  //                                                 Icons.date_range,
  //                                                 color: Colors.black54,
  //                                               ),
  //                                               border: InputBorder.none,
  //                                               contentPadding:
  //                                                   const EdgeInsets.fromLTRB(
  //                                                       14, 0, 14, 14),
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     )
  //                                   : SubRadioListType(
  //                                       size: size,
  //                                       list: StringListConstraint
  //                                           .sortEventFilter,
  //                                       data: eventSort)),
  //                     )
  //                   ],
  //                 ),
  //                 buildButton(
  //                   size: size,
  //                   fontSize: 0.05,
  //                   heightSize: 0.06,
  //                   widthSize: 0.9,
  //                   text: StringConstraint.apply,
  //                   onTap: () {
  //                     setState(() {
  //                       eventPageCount = 0;
  //                       eventListMain.clear();
  //                       getEventData();
  //                     });
  //                     Navigator.pop(context);
  //                   },
  //                 ),
  //               ],
  //             ),
  //           );
  //         });
  //       });
  // }

  filterCity(value) {
    cityListMain.clear();
    if (value == "") {
      for (int i = 0; i < StringListConstraint.cityData.length; i++) {
        cityListMain.add(CityData(
          id: StringListConstraint.cityData[i].id,
          state: StringListConstraint.cityData[i].state,
          name: StringListConstraint.cityData[i].name,
        ));
        // if (mounted) {
        setState(() {});
        // }
      }
    } else {
      for (int i = 0; i < StringListConstraint.cityData.length; i++) {
        if (StringListConstraint.cityData[i].name
            .toString()
            .toLowerCase()
            .contains(value.toLowerCase())) {
          cityListMain.add(CityData(
            id: StringListConstraint.cityData[i].id,
            state: StringListConstraint.cityData[i].state,
            name: StringListConstraint.cityData[i].name,
          ));
        }
        if (mounted) {
          setState(() {});
        }
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor, // <-- SEE HERE
              onPrimary: AppColors.lightGrey, // <-- SEE HERE
              onSurface: Colors.black, // <-- SEE HERE
            ),
            textTheme: const TextTheme(
              bodyText2: TextStyle(color: Colors.black),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                textStyle: TextStyle(fontFamily: AppFont.latoRegular),
                primary: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        startDateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _endDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor, // <-- SEE HERE
              onPrimary: AppColors.lightGrey, // <-- SEE HERE
              onSurface: Colors.black, // <-- SEE HERE
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                textStyle: TextStyle(fontFamily: AppFont.latoRegular),

                primary: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      firstDate: startDateController.text.isEmpty
          ? DateTime.now()
          : DateTime.parse(satedDate(startDateController.text)),
      lastDate: DateTime(2200),
    );

    if (picked != null) {
      setState(() {
        endDateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }

  ///Treat Filter
  treatFilterView() {
    int selectedFilter = 0;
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
                children: [
                  BottomSheetHeader(
                    size: size,
                    onTap: () {
                      Navigator.pop(context);
                    },
                    onFilterTapped: () {
                      setState(() {
                        treatPageCount = 0;
                        treatListMain.clear();
                        getTreatData();
                      });
                    },
                    text: StringConstraint.treatsFilter,
                    showFilterIcon: true,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: size.width * 0.3,
                        height: size.height * 0.55,
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: size.width * 0.02),
                              child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: StringListConstraint
                                      .treatsMainFilterList.length,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: () {
                                        setState(() {
                                          selectedFilter = index;
                                        });
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.01,
                                            vertical: size.height * 0.01),
                                        child: Text(
                                          StringListConstraint
                                              .treatsMainFilterList[index],
                                          textAlign: TextAlign.justify,
                                          style: TextStyle(
                                              fontSize: size.width * 0.04,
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
                                              decorationThickness: 2),
                                        ),
                                      ),
                                    );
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
                            child: TreatsCategoryFilter(
                                size: size,
                                list: StringListConstraint.treatCategoryList,
                                selectedList: treatSelectedValue)),
                      )
                    ],
                  ),
                  buildButton(
                    size: size,
                    fontSize: 0.05,
                    heightSize: 0.06,
                    widthSize: 0.9,
                    text: StringConstraint.apply,
                    onTap: () {
                      setState(() {
                        treatPageCount = 0;
                        treatListMain.clear();
                        getTreatData();
                      });
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          });
        });
  }
}
