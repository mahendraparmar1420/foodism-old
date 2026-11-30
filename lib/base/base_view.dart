 import 'package:flutter/material.dart';

abstract class BaseView<T> {
  void onError(String key);

  void showError(String errorMessage, ScaffoldState state,{Color color});

  void showMessage(String message, ScaffoldState state,{Color color});

  void showProgress();

  void hideProgress();
}
