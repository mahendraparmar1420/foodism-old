import 'package:shared_preferences/shared_preferences.dart';

/// SingleTone class to store shared preferences instance
class IOStore
{
  static final IOStore _ioStore = IOStore._internal();
  factory IOStore()
  {
    return _ioStore;
  }
  IOStore._internal();

  late SharedPreferences prefInstance;
  late double widthValue;
}