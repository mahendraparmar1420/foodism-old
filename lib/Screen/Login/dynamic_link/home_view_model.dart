import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';

import 'dynamic_link.dart';

class HomeViewModel extends ChangeNotifier {
  final deeplinkApi = GetIt.I.get<DynamicLinksApi>();

  HomeViewModel() {
    deeplinkApi.handleDynamicLink();
  }
}