import 'dart:io';
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseConfig {
  static FirebaseOptions get platformOptions {
    if (Platform.isIOS || Platform.isMacOS) {
      // iOS and MacOS
      return const FirebaseOptions(
        appId: '1:356177417924:ios:85945d0d7a2c1bfbcb9b91',
        apiKey: 'AIzaSyBveeNZa2QswXiHiSLPpaM77-zflcqh7Js',
        projectId: 'foodism-6c670',
        messagingSenderId: '356177417924',
        iosBundleId: 'food.foodism.xyz',
        iosClientId: '356177417924-5i2dn7cmqep6aikjbtsh54s3qtlti2t9.apps.googleusercontent.com',
        storageBucket: "foodism-6c670.appspot.com",
      );
    } else {
      // Android
      return const FirebaseOptions(
          appId: '1:356177417924:ios:85945d0d7a2c1bfbcb9b91',
          apiKey: 'AIzaSyBveeNZa2QswXiHiSLPpaM77-zflcqh7Js',
          projectId: 'foodism-app',
          messagingSenderId: '356177417924',
          androidClientId: '356177417924-5i2dn7cmqep6aikjbtsh54s3qtlti2t9.apps.googleusercontent.com'
      );
    }
  }
}