import 'dart:math';

import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:flutter/material.dart';
import 'no_internet.dart';

Future<InternetConnectionStatus> statusChecker() async {

  var hasInternet = await InternetConnectionChecker().connectionStatus;

  return hasInternet;
}

void noInternetNavigator(BuildContext context){

  Navigator.push(context, MaterialPageRoute(builder: (context)=>const NoInternet()));

}


class BackendService {
  static Future<List<Map<String, String>>> getSuggestions(String query) async {
    await Future<void>.delayed(Duration(seconds: 1));

    return List.generate(3, (index) {
      return {
        'name': query + index.toString(),
        'price': Random().nextInt(100).toString()
      };
    });
  }
}



// class ProductPage extends StatelessWidget {
//   final Map<String, String>? product;
//
//   ProductPage({ this.product});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(50.0),
//         child: Column(
//           children: [
//             Text(
//               product['name']!,
//               style: Theme.of(context).textTheme.headline5,
//             ),
//             Text(
//               product['price']! + ' USD',
//               style: Theme.of(context).textTheme.subtitle1,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }