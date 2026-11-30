import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Recipes/recipes_screen.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class CookingTimeFilter extends StatefulWidget {
  CookingTimeFilter({Key? key, required this.list, required this.size}) : super(key: key);
  final List<String> list;
  final Size size;

  @override
  State<CookingTimeFilter> createState() => _CookingTimeFilterState();
}

class _CookingTimeFilterState extends State<CookingTimeFilter> {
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
                  groupValue: cooking,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      cooking = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
              ),
              InkWell(
                onTap: (){
                  setState((){
                    cooking = index;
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
