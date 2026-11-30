import 'dart:io';

class GetDeviceInfo {
  /// For Getting Device Info
  static whichPlatform() async {
      /// Check Platform is Android
      if (Platform.isAndroid) {
        print("android");
        return 'ANDROID';
      }
      /// Check Platform is IOS
      else if (Platform.isIOS) {
        print("Ios");
        return 'IOS';
      }

  }
}
