import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/dish_type_response.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class DishTypeFilter extends StatefulWidget {
  const DishTypeFilter(
      {Key? key,
      required this.list,
      required this.size,
      required this.selectedList})
      : super(key: key);

  final List<DishSortList> list;
  final Size size;
  final List<int> selectedList;

  @override
  State<DishTypeFilter> createState() => _DishTypeFilterState();
}

class _DishTypeFilterState extends State<DishTypeFilter> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ListView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        itemCount: widget.list.length,
        itemBuilder: (context, index) {
          return Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: size.height * 0.045,
                child: Checkbox(
                  activeColor: AppColors.appRedColor,
                  value: widget.selectedList.contains(widget.list[index].id) ==
                      true
                      ? true
                      : false,
                  onChanged: (bool? val) {
                    print(val);
                    setState(() {
                      if (val == true) {
                        widget.selectedList.add(widget.list[index].id!);
                      }
                      if (val == false) {
                        widget.selectedList.remove(widget.list[index].id!);
                      }
                      // widget.selectedList[index];
                    });
                  },
                ),
              ),
              InkWell(
                onTap: (){
                  setState((){
                    if((widget.selectedList.contains(widget.list[index].id) == true ? true : false) == false)
                    {
                      widget.selectedList.add(widget.list[index].id!);
                    }
                    else{
                      widget.selectedList.remove(widget.list[index].id!);
                    }
                  });
                },
                child: Text(widget.list[index].name!,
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
