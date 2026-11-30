import 'package:foodism/Constraint/string_constraint.dart';

dishType(int id){
  var data;
  for (int i = 0; i < StringListConstraint.dishType.length; i++) {
    if (StringListConstraint.dishType.every((element) {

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