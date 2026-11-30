import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foodism/API/Recipe/recipe_controller.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/Main%20Display/main_home.dart';
import 'package:provider/provider.dart';

import '../../Utils/share_pref.dart';
import '../../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  RecipeProvider recipeProvider = RecipeProvider();
  @override
  void initState() {
    super.initState();
    fetchDataAndNavigate();
    if (routeToGo == '/chat') {
    } else if (routeToGo == "/referralCode") {
      LoginScreen(referCode: IOStore().prefInstance.getString("referralCode"));
    } else {
      Future.delayed(const Duration(seconds: 3), () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const MainHomeScreen(),
          ),
          (Route<dynamic> route) => false,
        );
      });
    }
  }

  ///------------Home Screen AllRecipes Tab API Call--------------
  fetchDataAndNavigate() async {
    context.read<RecipeProvider>().apiCall(
        cuisineType: [],
        dietCategory: [],
        dishType: [],
        recipeIngredientCount: null,
        recipeTab: [],
        order: 'reaction',
        orderDirection: 'c2u',
        cookingTime: null);

    // await context.watch<RecipeProvider>().initialApiCall();
    // await Provider.of<RecipeProvider>(context,listen: false).initialApiCall();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFF8F9F2),
        // backgroundColor: const Color(0xFFF5F9F2),
        body: Center(child: Image.asset("assets/Image/SplashScreen.gif")));
  }
}
