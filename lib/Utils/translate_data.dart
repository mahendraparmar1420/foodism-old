// import 'package:flutter_language_identification/flutter_language_identification.dart';
import 'package:translator/translator.dart';

class TranslateOwn {
  static Future translateData({required String text}) async {
    print("Text ===>>> $text");
    var data = "";
    if (text.isNotEmpty || text != "null") {

      GoogleTranslator translator = GoogleTranslator();

      await translator.translate(text, to: "en").then((value) {
        print("value ==>>:::: ${value.toString()}");
        data = value.toString();
      });
    }
    else{
    }
    return text.isEmpty && text == "null" ? null : data;
  }
}
