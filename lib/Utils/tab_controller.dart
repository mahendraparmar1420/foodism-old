import 'package:flutter/material.dart';

import '../Screen/Following Page/model/entity/following_response.dart';
import '../chatModule/modal/message.dart';

/// Product TAB ENUM
enum Tabs { home, search, burgerMenu, account }

/// Product TAB Changing CLASS Notifier
class HomeTabController extends ChangeNotifier {
  var bottomNavIndex = 0;
  var currentProductTab = Tabs.home;

  void changeProductTab(newProductTab, index) {
    currentProductTab = newProductTab;
    bottomNavIndex = index;
    notifyListeners();
  }
}

/// Recipe/Event/Treat Tab Controller
class RecipeController extends ChangeNotifier {
  int value = 0;

  void changeRecipeTab(int index) {
    value = index;
    notifyListeners();
  }
}

class APICallingController extends ChangeNotifier {
  bool value = false;

  void changeValue(bool val) {
    value = val;
    notifyListeners();
  }
}

/// Recipe Upload Controller
enum UploadTabs {
  coverPhoto,
  stepImage,
  video,
}

class UploadRecipeController extends ChangeNotifier {
  bool uploadRecipe = false;
  var currentProductTab = UploadTabs.coverPhoto;
  int uploadValue = 0;

  void changeProductTab(UploadTabs newProductTab) {
    currentProductTab = newProductTab;
    notifyListeners();
  }

  void changeUploadRecipe(bool value) {
    uploadRecipe = value;
    notifyListeners();
  }

  void changeUploadValue(int value) {
    uploadValue = value;
    notifyListeners();
  }
}

/// Treat Upload Controller
enum UploadTreatTabs {
  coverPhoto,
  video,
}

/// Treats (VLOG) Upload Controller
class UploadTreatController extends ChangeNotifier {
  bool uploadTreat = false;
  var currentTreatTab = UploadTreatTabs.coverPhoto;

  void changeProductTab(UploadTreatTabs newProductTab) {
    currentTreatTab = newProductTab;
    notifyListeners();
  }

  void changeUploadRecipe(bool value) {
    uploadTreat = value;
    notifyListeners();
  }
}

///Chat Module
class DataProvider extends ChangeNotifier {
  String roomId = 'ROOM_1';

  void getChatId(value) {
    roomId = value;
    notifyListeners();
  }

  List<MessageModel> search = [];

  void list(value) {
    if (search.every((element) => element.snapshotId != value.snapshotId)) {
      search.add(value);
    }
    // notifyListeners();
  }
}

class GetBalanceController extends ChangeNotifier {
  dynamic balanceValue = 0;

  changeBalance(balance) {
    balanceValue = balance;
    notifyListeners();
  }
}

///AppWalkThrough
class AppWalkThroughChanger extends ChangeNotifier {
  ///Home Screen Intro
  bool recipeFilterWalk = false;
  bool notificationDM = false;
  bool userThreeDots = false;
  bool mainThreeTab = false;

  ///Profile Screen Intro
  bool drawerIntro = false;
  bool accountWalkIntro = false;

  ///Home Screen
  recipeFilterValue(bool value) {
    recipeFilterWalk = value;
    notifyListeners();
  }

  notificationFilterValue(bool value) {
    notificationDM = value;
    notifyListeners();
  }

  userProfileFilterValue(bool value) {
    userThreeDots = value;
    notifyListeners();
  }

  mainThreeTabChange(bool value) {
    mainThreeTab = value;
    notifyListeners();
  }

  ///Profile Section
  drawerIntroValue(bool value) {
    drawerIntro = value;
    notifyListeners();
  }

  accountIntroValue(bool value) {
    accountWalkIntro = value;
    notifyListeners();
  }
}

/// Recipe Treat Emoji / Count Navigator Pop
class RecipeTreatModel {
  int? id;
  String? reaction;
  int? count;

  RecipeTreatModel({this.id, this.reaction, this.count});
}

class RecipeTreatChangeNotifier extends ChangeNotifier {
  RecipeTreatModel recipeTreat = RecipeTreatModel();

  changeRecipeTreatValue(RecipeTreatModel recipeTreatModel) {
    recipeTreat = recipeTreatModel;
    print(recipeTreat.reaction);
    print(recipeTreat.count);

    notifyListeners();
  }
}

/// Follow / UnFollow Count Update Using Notify Listener

class FollowCountId {
  String? id;
  String? type;
  FollowingList? modelData;

  FollowCountId({this.id, this.type, this.modelData});
}

class FollowUnFollowNotify extends ChangeNotifier {
  List<FollowCountId> modelDataList = [];

  changeFollowUnFollowValue(FollowCountId modelData) {
    modelDataList.add(modelData);
    notifyListeners();
  }

  removeAtIndex(int index) {
    modelDataList.removeAt(index);
    notifyListeners();
  }
}

class LoaderNotify extends ChangeNotifier {
  bool value = false;

  toggleIconState() {
    value = !value;
    notifyListeners();
  }
}
