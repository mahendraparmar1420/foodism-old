/// File Name : getLanguageName.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-DEC-2022
/// Purpose : Get Language Name

import 'package:foodism/Constraint/string_constraint.dart';
/// This Used For Getting a Language Name From API
translateData(int id){
  var data;
  for (int i = 0; i < StringListConstraint.languageData.length; i++) {
    if (StringListConstraint.languageData.every((element) {

      if(element.id == id)
      {
        data =  "${element.name}";
      }
      return true;

    }
    ));

  }
  return data;
}


/// This used for Getting User Input Text Language

String getLanguageName(String str){

  var persian = RegExp(r'[\u0600-\u06FF]');
  var english = RegExp(r'[a-zA-Z]');
  var arabic = RegExp(r'[\u0750-\u077F]');
  var chinese = RegExp(r'[\u4E00-\u9FFF]');
  var japanese = RegExp(r'[\u3040-\u309F]');
  var korean = RegExp(r'[\uAC00-\uD7AF]');

  if (persian.hasMatch(str)) {
    return 'Persian';
  } else if (english.hasMatch(str)) {
    return 'English';
  } else if (arabic.hasMatch(str)) {
    return 'Arabic';
  } else if (chinese.hasMatch(str)) {
    return 'Chinese';
  } else if (japanese.hasMatch(str)) {
    return 'Japanese';
  } else if (korean.hasMatch(str)) {
    return 'Korean';
  } else {
    return 'Other';
  }
}