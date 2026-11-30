import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Recipes/recipes_screen.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class SortFilter extends StatefulWidget {
   SortFilter({Key? key, required this.list, required this.size}) : super(key: key);
  final List<String> list;
  final Size size;

  @override
  State<SortFilter> createState() => _SortFilterState();
}

class _SortFilterState extends State<SortFilter> {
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
                  groupValue: sort,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                     sort = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
              ),
              InkWell(
                onTap: (){
                  setState((){
                    sort = index;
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
