import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Recipes/recipes_screen.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class IngrediantsFilter extends StatefulWidget {
  IngrediantsFilter({Key? key, required this.list, required this.size}) : super(key: key);
  final List<String> list;
  final Size size;

  @override
  State<IngrediantsFilter> createState() => _IngrediantsFilterState();
}

class _IngrediantsFilterState extends State<IngrediantsFilter> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: widget.list.length,
        itemBuilder: (context, index) {
          return Row(
            children: [
              SizedBox(
                height: size.height * 0.045,
                child: Radio(
                  value: index,
                  groupValue: ingredients,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      ingredients = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
              ),
              InkWell(
                onTap: (){
                  setState((){
                  ingredients = index;
                  });
                },
                child: Text(widget.list[index],
                    style: TextStyle(
                      fontSize: widget.size.width * 0.04,
                      fontFamily: AppFont.latoRegular,
                      fontWeight: FontWeight.w500,
                    )),
              ),
            ],
          );
        });
  }
}
