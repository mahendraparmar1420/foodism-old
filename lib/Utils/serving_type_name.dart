import 'package:foodism/Constraint/string_constraint.dart';

servingType(int id){
  var data;
  for (int i = 0; i < StringListConstraint.servingTypeList.length; i++) {
    if (StringListConstraint.servingTypeList.every((element) {

      if(element.id == id)
      {
        data =  "${element.name}";
      }
      return true;

    }
    ));

  }
  return data == null ? "" : data;
}