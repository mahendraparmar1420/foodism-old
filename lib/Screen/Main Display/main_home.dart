import 'dart:io';

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:foodism/Constraint/api_message_string_constants.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Account/account_screen.dart';
import 'package:foodism/Screen/Burger%20Menu/add_business_screen.dart';
import 'package:foodism/Screen/City/bloc/city_bloc.dart';
import 'package:foodism/Screen/City/entity/city_response.dart';
import 'package:foodism/Screen/Followers%20Screen/model/bloc/followers_bloc.dart';
import 'package:foodism/Screen/Followers%20Screen/model/entity/followers_response.dart';
import 'package:foodism/Screen/Following%20Page/model/bloc/following_bloc.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/bloc/cuisine_preferences_bloc.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/bloc/diet_category_bloc.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/bloc/dish_sort_bloc.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/bloc/langauge_bloc.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/bloc/unit_bloc.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/diet_category_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/dish_type_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/language_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/unit_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/bloc/recipe_bookmark_bloc.dart';
import 'package:foodism/Screen/Home_screen/home_screen.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Search/search_screen.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/tab_controller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../API/Recipe/search_recipe_controller.dart';
import '../../API/Recipe/video_recipe_controller.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/bottomNavigationController.dart';
import '../../Utils/loginOrSignup.dart';
import '../../Utils/share_pref.dart';
import '../../Utils/show_host_event_bottom_sheet.dart';
import '../../main.dart';
import '../Account/model/bloc/me_bloc.dart';
import '../Home_screen/Filter/model/entity/cuisine_preference_response.dart';
import '../Home_screen/Recipes/model/bloc/recipe_list_bloc.dart';
import '../Home_screen/Recipes/model/bloc/serving_type_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_bookmark.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_request.dart';
import '../Home_screen/Recipes/model/entity/serving_type_response.dart';
import '../Home_screen/Treats/model/bloc/treat_category_bloc.dart';
import '../Intro/Home Screen/intro_main.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key, this.notificationAppLaunchDetails})
      : super(key: key);
  final NotificationAppLaunchDetails? notificationAppLaunchDetails;

  static const String routeName = '/';

  bool get didNotificationLaunchApp =>
      notificationAppLaunchDetails?.didNotificationLaunchApp ?? false;

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen>
    with TickerProviderStateMixin {
  final iconList = <IconData>[
    Icons.home_rounded,
    Icons.search,
    CupertinoIcons.book,
    Icons.account_circle,
  ];

  /// Diet Category
  final DietCategoryResponse dietCategoryResponse = DietCategoryResponse();
  final DietCategoryBloc dietCategoryBloc = DietCategoryBloc();

  ///Cuisines Type
  final CuisinesPreferenceResponse cuisinesTypeResponse =
      CuisinesPreferenceResponse();
  final CuisinePreferencesBloc cuisinePreferencesBloc =
      CuisinePreferencesBloc();

  /// Dish sort
  final DishSortResponse dishSortResponse = DishSortResponse();
  final DishSortBloc dishSortBloc = DishSortBloc();

  ///Following
  final FollowingResponse followingResponse = FollowingResponse();
  final FollowingBloc followingBloc = FollowingBloc();

  ///Subscribe
  final SubscribeResponse subScribeResponse = SubscribeResponse();
  final SubscribeBloc subscribeBloc = SubscribeBloc();

  ///Bookmark
  final RecipeBookMarkResponse recipeBookMarkResponse =
      RecipeBookMarkResponse();
  final RecipeBookMarkBloc recipeBookMarkBloc = RecipeBookMarkBloc();

  final UnitResponse unitResponse = UnitResponse();
  final UnitBloc unitBloc = UnitBloc();

  ///City
  final CityResponse cityResponse = CityResponse();
  final CityBloc cityBloc = CityBloc();

  /// serving Type
  final ServingTypeBloc servingTypeBloc = ServingTypeBloc();
  final ServingTypeResponse servingTypeResponse = ServingTypeResponse();

  ///Language
  final LanguageResponse languageResponse = LanguageResponse();
  final LanguageBloc languageBloc = LanguageBloc();

  ///ME
  MeBloc meBloc = MeBloc();

  ///Intro
  MainIntro mainIntro = MainIntro();

  ///Recipe List
  RecipeListRequest recipeListRequest = RecipeListRequest();
  RecipeListBloc recipeListBloc = RecipeListBloc();

  ///Treat Category
  final TreatCategoryBloc treatCategoryBloc = TreatCategoryBloc();

  Future<void> _isAndroidPermissionGranted() async {
    if (Platform.isAndroid) {
      final bool granted = await flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>()
              ?.areNotificationsEnabled() ??
          false;

      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    ///--------------Search Screen Recipe API will call---------------

    // if(SharedPref.localStorage.getBool(SharedPrefConstraint.loadAPI) == true) {
    getData();

    ///------------Home Screen VideoRecipes Tab API Call--------------
    context.read<VideoRecipeProvider>().apiCall(
        cuisineType: [],
        dietCategory: [],
        dishType: [],
        recipeIngredientCount: null,
        recipeTab: ["video"],
        order: 'reaction',
        orderDirection: 'c2u',
        cookingTime: null);

    ///------------Search Screen Recipes Tab API Call--------------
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

    mainIntro.createTutorial();
    if (SharedPref.localStorage.getBool(SharedPrefConstraint.recipeTour) ==
        true) {
      Future.delayed(const Duration(milliseconds: 400), () {
        mainIntro.showTutorial(context);
      });
    }
    // createTutorial();
    // Future.delayed(, showTutorial);
    // Future.delayed(const Duration(seconds: 1), showTutorial(context));
    // }
  }

  getData() async {
    await Permission.notification.request();
    dietCategoryBloc.dietCategoryDs();
    dietCategoryListener();
    cuisinePreferencesBloc.cuisinePreferenceDs();
    cuisinesPreferenceListener();
    dishSortBloc.dishTypeDS();
    dishSortListener();
    unitBloc.unitDs();
    unitListener();
    cityBloc.city();
    cityListener();
    languageBloc.languageCategoryDs();
    languageCategoryListener();
    servingTypeBloc.servingTypeDs();
    servingTypeListener();
    // treatCategoryBloc.treatCategoryDs();
    // treatCategoryListener();

    if (getUserToken() != "") {
      followingBloc.followDs();
      followingListener();
      recipeBookMarkBloc.recipeBookMarkDS();
      bookMarkListener();
      meBloc.me();
      listenForProfile();
    }
  }

  recipeListBlocListen() {
    recipeListBloc.recipeState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          // recipeListMain.clear();
          StringConstraint.totalRecipe = value.data!.meta!.total!;
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (StringListConstraint.recipeListMain
                .every((element) => element.id != value.data!.data![i].id)) {
              StringListConstraint.recipeListMain.add(value.data!.data![i]);
            }
          }
          if (mounted) {
            setState(() {});
          }
        } else {
          // if (value.data!.errors![0].message ==
          //     "E_UNAUTHORIZED_ACCESS: Unauthorized access") {
          //   // StringConstraint.unAuthorisedText.showToast(context);
          //   // Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.home, 0);
          //   // AppUtils.instance.popScreen(context);
          //   SharedPref.localStorage.remove(SharedPrefConstraint.token);
          // }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Diet Category
  dietCategoryListener() {
    dietCategoryBloc.dietState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.dietCategory = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.dietCategory = value.data!.data!;
          StringListConstraint.dietCategory.sort((a, b) {
            return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
          });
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

  /// Serving Type
  servingTypeListener() {
    servingTypeBloc.servingTypeState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.servingTypeList = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.servingTypeList = value.data!.data!;
          StringListConstraint.servingTypeList.sort((a, b) {
            return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
          });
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

  /// Treat Category
  treatCategoryListener() {
    treatCategoryBloc.treatCategoryState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.treatCategoryList = [];
        if (value.data!.data!.isNotEmpty) {
          for (int i = 0; i < value.data!.data!.length; i++) {
            if (value.data!.data![i].status.toString() == "1") {
              StringListConstraint.treatCategoryList.add(value.data!.data![i]);
            }
          }
          if (mounted) {
            StringListConstraint.treatCategoryList.sort((a, b) {
              return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
            });
            setState(() {});
          }
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Language Category
  languageCategoryListener() {
    languageBloc.languageState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.languageData = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.languageData = value.data!.data!;
          StringListConstraint.languageData.sort((a, b) {
            return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
          });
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

  ///Unit Category
  unitListener() {
    unitBloc.unitState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.unitListType = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.unitList = value.data!.data!;
          StringListConstraint.unitList.sort((a, b) {
            return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
          });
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

  ///City list
  cityListener() {
    cityBloc.cityState.listen((value) {
      if (value.isCompleted()) {
        StringListConstraint.cityData = [];

        if (value.data!.success == true) {
          StringListConstraint.cityData = value.data!.data!;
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

  /// Me Data
  listenForProfile() {
    meBloc.meState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          if (mounted) {
            SharedPref.localStorage.setString(
                SharedPrefConstraint.referralCode,
                value.data!.data!.referralCode == null
                    ? ""
                    : value.data!.data!.referralCode.toString());

            print("Referral Code ===>>>>  ${value.data!.data!.referralCode}");
            SharedPref.localStorage.setString(SharedPrefConstraint.mobileNumber,
                value.data!.data!.phNumber.toString());
            SharedPref.localStorage.setString(SharedPrefConstraint.countryCode,
                value.data!.data!.countryCode.toString());
            SharedPref.localStorage.setString(SharedPrefConstraint.emailId,
                value.data!.data!.email.toString());
            SharedPref.localStorage.setString(
                SharedPrefConstraint.userID, value.data!.data!.id.toString());
            SharedPref.localStorage.setString(SharedPrefConstraint.userName,
                value.data!.data!.name.toString());
            SharedPref.localStorage.setString(
                SharedPrefConstraint.userHandler,
                value.data!.data!.handler.toString() == "null"
                    ? ""
                    : value.data!.data!.handler.toString());
            SharedPref.localStorage.setString(
                SharedPrefConstraint.userImage,
                value.data!.data!.images!.isEmpty
                    ? ""
                    : value.data!.data!.images![0].imagePath.toString());

            IOStore().prefInstance.setString(SharedPrefConstraint.userName,
                value.data!.data!.name.toString());
            IOStore().prefInstance.setString(
                SharedPrefConstraint.userID, value.data!.data!.id.toString());
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Get BookMarks Listener
  bookMarkListener() {
    recipeBookMarkBloc.bookmarkState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.recipeBookMarkList = [];
        StringListConstraint.eventBookMarkList = [];
        StringListConstraint.treatBookMarkList = [];

        if (value.data!.success == true) {
          StringListConstraint.recipeBookMarkList = value.data!.data!.recipes!;
          StringListConstraint.eventBookMarkList = value.data!.data!.events!;
          StringListConstraint.treatBookMarkList = value.data!.data!.treats!;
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

  ///Following Listener
  followingListener() {
    followingBloc.followingState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.followingList = [];
        if (value.data!.success == true) {
          StringListConstraint.followingList = value.data!.data!;
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
            AppUtils.instance
                .pushScreen(context, const LoginScreen(), isRemoveUntil: true);
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  ///Subscribe Listener
  subscribeListener() {
    subscribeBloc.subscribeState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.subscribeList = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.subscribeList = value.data!.data!;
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

  ///Cuisines Type
  cuisinesPreferenceListener() {
    cuisinePreferencesBloc.cuisinesState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.cuisinesType = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.cuisinesType = value.data!.data!;
          StringListConstraint.cuisinesType.sort((a, b) {
            return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
          });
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

  ///Dish Sort Type
  dishSortListener() {
    dishSortBloc.dishTypeState.listen((value) async {
      if (value.isCompleted()) {
        StringListConstraint.dishType = [];
        if (value.data!.data!.isNotEmpty) {
          StringListConstraint.dishType = value.data!.data!;
          StringListConstraint.dishType.sort((a, b) {
            return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
          });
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

  @override
  Widget build(BuildContext context) {
    print("Token::${getUserToken()}::");
    return WillPopScope(
      onWillPop: () {
        return appCloseBottomSheet(context);
      },
      child: Scaffold(
        extendBody: true,
        appBar: AppBarShow.appBarShow(color: Colors.white),
        backgroundColor: Colors.white,
        body: Provider.of<HomeTabController>(context, listen: true)
                    .bottomNavIndex ==
                0
            ? const HomeScreen()
            : Provider.of<HomeTabController>(context, listen: true)
                        .bottomNavIndex ==
                    1
                ? const SearchScreen()
                : Provider.of<HomeTabController>(context, listen: true)
                            .bottomNavIndex ==
                        2
                    ? const AddBusiness()
                    : const AccountScreen(),
        floatingActionButton:
            Provider.of<BottomNavigationController>(context, listen: false)
                        .scrollPosition ==
                    false
                ? Visibility(
                    visible: MediaQuery.of(context).viewInsets.bottom == 0.0,
                    child: FloatingActionButton(
                      key: mainIntro.floatingButtonKey,
                      onPressed: () {
                        // Navigator.push(context, MaterialPageRoute(builder: (context)=>const TestingIntro()));
                        // AppUtils.instance.pushScreen(context, const TestingIntro());
                        if (getUserToken() == "") {
                          loginOrSignupBottomSheet(context);
                        } else {
                          showHostEventBottomSheet(context);
                        }
                      },
                      backgroundColor: AppColors.appRedColor,
                      child: const Icon(Icons.add),
                    ),
                  )
                : Container(),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.miniCenterDocked,
        bottomNavigationBar:
            Provider.of<BottomNavigationController>(context, listen: true)
                        .scrollPosition ==
                    false
                ? AnimatedBottomNavigationBar(
                    backgroundColor: const Color(0xFF212121),
                    activeColor: AppColors.appRedColor,
                    inactiveColor: const Color(0xFF7a705b),
                    leftCornerRadius: 20,
                    iconSize: MediaQuery.of(context).size.width * 0.08,
                    blurEffect: true,
                    rightCornerRadius: 20,
                    icons: iconList,
                    notchMargin: 4,
                    activeIndex:
                        Provider.of<HomeTabController>(context, listen: true)
                            .bottomNavIndex,
                    gapLocation: GapLocation.center,
                    notchSmoothness: NotchSmoothness.sharpEdge,
                    onTap: (index) => index == 3 && getUserToken() == ""
                        ? loginOrSignupBottomSheet(context)
                        : Provider.of<HomeTabController>(context, listen: false)
                            .changeProductTab(
                                index == 0
                                    ? Tabs.home
                                    : index == 1
                                        ? Tabs.search
                                        : index == 2
                                            ? Tabs.burgerMenu
                                            : Tabs.account,
                                index)
                    //other params
                    )
                : const SizedBox.shrink(),
      ),
    );
  }
}
