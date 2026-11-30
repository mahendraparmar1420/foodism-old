import 'dart:async';
import 'dart:convert';
import 'dart:io'
    show HttpClient, HttpOverrides, Platform, SecurityContext, X509Certificate;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:foodism/API/Recipe/recipe_controller.dart';
import 'package:foodism/Screen/Login/login_screen.dart';
import 'package:foodism/Screen/splash_screen/splash_screen.dart';
import 'package:foodism/Utils/bottomNavigationController.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'API/Recipe/search_recipe_controller.dart';
import 'API/Recipe/video_recipe_controller.dart';
import 'Constraint/shared_preferences_constraint.dart';
import 'Screen/Login/dynamic_link/get_it_setup.dart';
import 'Screen/Login/dynamic_link/home_view_model.dart';
import 'Utils/default_firebase_config.dart';
import 'Utils/share_pref.dart';
import 'Utils/tab_controller.dart';
import 'Utils/timeController.dart';
import 'chatModule/chatted_user_list.dart';

///Notification Object 1
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

///Android Notification Channel 2
const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    importance: Importance.high,
    playSound: true);

var initializationSettingsAndroid =
    const AndroidInitializationSettings('@mipmap/launcher_icon');
var initializationSettingsIOS = const IOSInitializationSettings();

///Root Navigation Route
String routeToGo = '/';
String? payload;

final GlobalKey<NavigatorState> navigatorKey =
    GlobalKey(debugLabel: "Main Navigator");

///Display Background Notification in Android
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseConfig.platformOptions,
  );
  await SharedPref.init();
  SharedPref.localStorage.setBool(SharedPrefConstraint.loadAPI, true);
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  IOStore _ioStore = IOStore();
  _ioStore.prefInstance = _prefs;
  _displayNotification(message);
  if (message.data['isChatNotification'] == 'true') {
    await _setPref(message);
    routeToGo = '/chat';
    navigatorKey.currentState?.pushNamed('/chat');
  } else {
    routeToGo = '/';
    navigatorKey.currentState?.pushNamed('/');
    // IOStore().prefInstance.setBool("isNotification", true);
  }
//  await _setPref(message);
  // routeToGo = '/chat';
//  navigatorKey.currentState?.pushNamed('/chat');
}

///Set Chat Pref
_setPref(data) async {}

///Display Notification
Future _displayNotification(RemoteMessage message) async {
  ///In chat check
  String currentChatId = SharedPref.localStorage
      .getString(SharedPrefConstraint.notificationCheck)
      .toString();

  if (currentChatId != "false") {
    flutterLocalNotificationsPlugin.show(
      message.hashCode,
      Platform.isAndroid ? message.data["title"] : message.notification!.title,
      //    :message.data["title"],
      Platform.isAndroid ? message.data["body"] : message.notification!.body,
      //: message.data["message"],
      NotificationDetails(
        android: AndroidNotificationDetails(channel.id, channel.name,
            channelDescription: channel.description,
            icon: '@mipmap/launcher_icon',
            //  styleInformation: styleInformation,
            priority: Priority.high),
        iOS: const IOSNotificationDetails(),
      ),
      payload: jsonEncode(message.data),
    );
  } else {}
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

var refercode;

/// Shared Prefrences
class SharedPref {
  static late SharedPreferences localStorage;
  static late PackageInfo packageInfo;

  static Future init() async {
    localStorage = await SharedPreferences.getInstance();
    packageInfo = await PackageInfo.fromPlatform();
    // check();
  }
}

///Handle dynamic link
void handleSuccessLinking(PendingDynamicLinkData data) async {
  final Uri deepLink = data.link;
  var isRefer = deepLink.pathSegments.contains('refer');
  if (isRefer) {
    routeToGo = '/referralCode';
    navigatorKey.currentState?.pushNamed('/referralCode');
  }

  var code = deepLink.queryParameters['code'];
  if (code != null) {
    IOStore().prefInstance.setString("referralCode", code.toString());
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      name: "FOODISM", options: DefaultFirebaseConfig.platformOptions);
  setUpGetIt();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  /// Shared Preferences Initialize
  await SharedPref.init();
  SharedPref.localStorage.setBool(SharedPrefConstraint.loadAPI, true);
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  IOStore _ioStore = IOStore();
  _ioStore.prefInstance = _prefs;
  HttpOverrides.global = MyHttpOverrides();

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  ///Background Notification Handling
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  FirebaseMessaging.instance.getToken().then((value) async {
    var token = value;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('fcmToken', token!);
  });

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid, iOS: initializationSettingsIOS);

  /// Notification Arrival Detail
  final NotificationAppLaunchDetails? notificationAppLaunchDetails =
      await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  flutterLocalNotificationsPlugin.initialize(initializationSettings);

  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    String currentChatId = SharedPref.localStorage
        .getString(SharedPrefConstraint.notificationCheck)
        .toString();

    if (currentChatId != "false") {
      if (Platform.isAndroid) {
        flutterLocalNotificationsPlugin.show(
          message.hashCode,
          Platform.isAndroid
              ? message.data["title"]
              : message.notification!.title,
          //   : message.data["title"],
          Platform.isAndroid
              ? message.data["body"]
              : message.notification!.body,
          //    : message.data["message"],
          NotificationDetails(
            android: AndroidNotificationDetails(channel.id, channel.name,
                channelDescription: channel.description,
                icon: '@mipmap/launcher_icon',
                //  styleInformation: styleInformation,
                priority: Priority.high),
            iOS: const IOSNotificationDetails(),
          ),
          payload: jsonEncode(message.data),
        );
      }
    } else {}
    // }
  });

  ///On select Handle For-ground Notification in Android
  Future<void> _selectNotification(String? payload) async {
    dynamic message = jsonDecode(payload.toString());
    if (payload != null) {
      if (message['isChatNotification'] == 'true') {
        await _setPref(message);
        routeToGo = '/chat';
        navigatorKey.currentState?.pushNamed('/chat');
      } else {
        routeToGo = '/';
        navigatorKey.currentState?.pushNamed('/');
      }
    } else {}
  }

  ///Without this method not working on iOS background redirect
  RemoteMessage? initialMessage =
      await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    if (initialMessage.data['isChatNotification'] == 'true') {
      routeToGo = '/chat';
      navigatorKey.currentState?.pushNamed('/chat');
      await _setPref(initialMessage.data);
    } else {
      routeToGo = '/';
      navigatorKey.currentState?.pushNamed('/');
      // IOStore().prefInstance.setBool("isNotification", true);
    }
  }

  ///On select Handle Background Notification in Android
  payload = notificationAppLaunchDetails!.payload;
  dynamic message = jsonDecode(payload.toString());
  if (payload != null) {
    if (message['isChatNotification'] == "true") {
      await _setPref(message);
      routeToGo = '/chat';
      navigatorKey.currentState?.pushNamed('/chat');
    } else {
      routeToGo = '/';
      navigatorKey.currentState?.pushNamed('/');
      // IOStore().prefInstance.setBool("isNotification", true);
    }
  }

  ///Display For-ground Notification in Android
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (Platform.isAndroid) {
      _displayNotification(message);
    }
  });

  ///On select Handle For-ground Notification in iOS
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
    if (message != null) {
      await _setPref(message);
      routeToGo = '/chat';
      navigatorKey.currentState?.pushNamed('/chat');
    } else {
      routeToGo = '/';
      navigatorKey.currentState?.pushNamed('/');
    }
  });

  ///On-Select Routing Method call
  flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onSelectNotification: _selectNotification,
  );

  /// RunApp Return Material Widget
  // FirebaseCrashlytics.instance.isCrashlyticsCollectionEnabled;

  /// Pass all uncaught errors to Crashlytics.

  // FlutterError.onError = (FlutterErrorDetails details) {
  //   FirebaseCrashlytics.instance.recordFlutterError(details);
  // };

  // await runZonedGuarded(() async {
  //   FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => HomeTabController(),
    ),
    ChangeNotifierProvider(
      create: (context) => BottomNavigationController(),
    ),
    ChangeNotifierProvider(
      create: (context) => RecipeController(),
    ),
    ChangeNotifierProvider(create: (context) => HomeViewModel()),
    ChangeNotifierProvider(create: (context) => APICallingController()),
    ChangeNotifierProvider<DataProvider>(create: (_) => DataProvider()),
    ChangeNotifierProvider(create: (context) => UploadRecipeController()),
    ChangeNotifierProvider(create: (context) => UploadTreatController()),
    ChangeNotifierProvider(create: (context) => GetBalanceController()),
    ChangeNotifierProvider(create: (context) => AppWalkThroughChanger()),
    ChangeNotifierProvider(create: (context) => RecipeTreatChangeNotifier()),
    ChangeNotifierProvider(create: (context) => TimerProvider()),
    ChangeNotifierProvider(create: (context) => FollowUnFollowNotify()),
    ChangeNotifierProvider(create: (context) => RecipeProvider()),
    ChangeNotifierProvider(create: (context) => VideoRecipeProvider()),
    ChangeNotifierProvider(create: (context) => SearchRecipeProvider()),
  ChangeNotifierProvider(create: (context) => LoaderNotify())

  ], child: MyApp()));
  // }, (error, stackTrace) {
  //   if (kDebugMode) {
  //   } else {
  //     FirebaseCrashlytics.instance.recordError(error, stackTrace);
  //   }
  // });

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
}

void hideKeyboard(BuildContext context) {
  FocusScopeNode currentFocus = FocusScope.of(context);
  if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
    FocusManager.instance.primaryFocus!.unfocus();
  }
}

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    initDynamicLinks();
    //  DynamicLinksApi().handleDynamicLink();
    super.initState();
  }

  initDynamicLinks() async {
    print("init Dynamic link");

    ///Handle Dynamic links
    await Future.delayed(const Duration(seconds: 4));
    var data = await FirebaseDynamicLinks.instance.getInitialLink();
    var deepLink = data?.link;
    if (deepLink != null) {
      print(deepLink.pathSegments.contains('refer'));
      var isRefer = deepLink.pathSegments.contains('refer');
      print("refer is ${isRefer}");
      if (isRefer) {
        routeToGo = '/referralCode';
        navigatorKey.currentState?.pushNamed('/referralCode');
        print("route to ${routeToGo}");
      }

      var code = deepLink.queryParameters['code'];
      if (code != null) {
        IOStore().prefInstance.setString("referralCode", code.toString());
      }
    }
    FirebaseDynamicLinks.instance.onLink.listen((dynamicLinkData) {
      handleSuccessLinking(dynamicLinkData);
    }).onError((error) {
      // Handle errors
    });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Foodism',
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        builder: (context, child) => GestureDetector(
              onTap: () {
                try {
                  Provider.of<BottomNavigationController>(context,
                          listen: false)
                      .changeController(false);
                  hideKeyboard(context);
                } catch (r) {}
              },
              child: MediaQuery(
                child: child!,
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
              ),
            ),
        theme: ThemeData(
            primarySwatch: Colors.blue, backgroundColor: Colors.grey.shade200),
        localeResolutionCallback: (deviceLocal, supportedLocales) {
          for (var local in supportedLocales) {
            if (local.languageCode == deviceLocal!.languageCode &&
                local.countryCode == deviceLocal.countryCode) {
              return deviceLocal;
            }
          }
          return supportedLocales.first;
        },

        ///Initial Route
        initialRoute: routeToGo,

        ///Handle On Generate Notification Route
        onGenerateRoute: (RouteSettings settings) {
          switch (settings.name) {
            // case '/display':
            //   return MaterialPageRoute(builder: (_) => MainHomeScreen());
            case '/chat':
              return MaterialPageRoute(builder: (_) => ChattedUserList());
            case '/referralCode':
              return MaterialPageRoute(
                  builder: (_) => LoginScreen(
                      referCode:
                          IOStore().prefInstance.getString("referralCode")));
            case '/':
              return MaterialPageRoute(builder: (_) => SplashScreen());
            default:
            //  return MaterialPageRoute(builder: (_) => SplashScreen());
          }
        });
  }
}
