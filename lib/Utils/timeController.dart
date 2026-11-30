import 'dart:async';

import 'package:flutter/material.dart';

class TimerProvider  extends ChangeNotifier{

  int start = 30;

  void changeValue(int value)
  {
    print("Value :::::: $value");
    start = value;
    print(start);
    notifyListeners();
  }

}