import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../main.dart';
import '../login_screen.dart';


class DynamicLinksApi {
 // final dynamicLink = FirebaseDynamicLinks.instance;
  final dynamicLink = FirebaseDynamicLinks.instance;

  handleDynamicLink() async {
    await dynamicLink.getInitialLink();
    dynamicLink.onLink.listen((PendingDynamicLinkData? data)async {
      handleSuccessLinking(data!);
    }).onError((error) {
      print('onLink error');
      print(error.message);
    });

    /// TODO
  //   final PendingDynamicLinkData? data = await dynamicLink.getInitialLink();
  //   final Uri? deepLink = data?.link;
  //
  //   if (deepLink != null) {
  //     AppUtils.instance.pushScreen(
  //         navigatorKey.currentContext!, LoginScreen(referCode:
  //         //"hello",
  //     deepLink.queryParameters['code']
  //     ),
  //         isRemoveUntil: true);
  //   }
   }
  //   await dynamicLink.getInitialLink();
  //   dynamicLink.onLink(onSuccess: (PendingDynamicLinkData? data) async {
  //     handleSuccessLinking(data!);
  //   }, onError: (error) async {
  //     print(error.message.toString());
  //   });
  // }

  Future<String> createReferralLink(String referralCode) async {
    final DynamicLinkParameters dynamicLinkParameters = DynamicLinkParameters(

      uriPrefix: 'https://foodism.page.link',
      link: Uri.parse('https://foodism.page.link//refer?code=$referralCode'),
      androidParameters: AndroidParameters(
        packageName: 'food.foodism.xyz',
      ),
      iosParameters:  IOSParameters(
        bundleId: 'food.foodism.xyz',
        minimumVersion: '0',
      ),
      socialMetaTagParameters: SocialMetaTagParameters(
        title: 'Refer A Friend',
        description: 'Refer and earn',
        imageUrl: Uri.parse('https://thumbs.dreamstime.com/z/refer-friend-referral-network-marketing-recommend-to-share-code-women-shout-megaphone-vector-illustration-187061862.jpg'),
      ),
    );

    final ShortDynamicLink shortLink = await dynamicLink.buildShortLink(dynamicLinkParameters);

    final Uri dynamicUrl = shortLink.shortUrl;
    print(dynamicUrl);
    return dynamicUrl.toString();
  }

  // void handleSuccessLinking(PendingDynamicLinkData data) async{
  //   final Uri deepLink = data.link;
  //
  //   var isRefer = deepLink.pathSegments.contains('refer');
  //   print("ISREFER =>>  $isRefer");
  //   if (isRefer) {
  //     var code = deepLink.queryParameters['code'];
  //     print("Code :::${code.toString()}");
  //     if (code != null) {
  //       SharedPreferences prefs = await SharedPreferences.getInstance();
  //       prefs.setString('referralCode', code);
  //       if(getUserToken() == "") {
  //         AppUtils.instance.pushScreen(
  //             navigatorKey.currentContext!, LoginScreen(referCode: code),
  //             isRemoveUntil: true);
  //       }
  //     }
  //   }
  // }



}