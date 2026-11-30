import 'package:flutter/material.dart';

class BottomNavigationController extends ChangeNotifier{

  bool scrollPosition = false;

  void changeController(bool value)
  {
    scrollPosition = value;
    notifyListeners();
  }

}