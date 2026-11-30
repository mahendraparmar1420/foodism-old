import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Screen/Home_screen/Filter/model/entity/diet_category_response.dart';

class DietCategoryFilter extends StatefulWidget {
  const DietCategoryFilter({Key? key, required this.list, required this.size, required this.selectedList}) : super(key: key);

  final List<DietCategoryList> list;
  final Size size;
  final List<int> selectedList;

  @override
  State<DietCategoryFilter> createState() => _DietCategoryFilterState();
}

class _DietCategoryFilterState extends State<DietCategoryFilter> {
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
                  // tristate: true,
                  value: widget.selectedList.contains(widget.list[index].id) == true ? true : false,
                  onChanged: (bool? val) {
                    print(val);
                    setState(() {
                      if(val == true)
                      {
                        widget.selectedList.add(widget.list[index].id!);
                      }
                      if(val == false)
                      {
                        widget.selectedList.remove(widget.list[index].id!);
                      }
                      // widget.selectedList[index];
                    });
                  },

                ),
              ), //Ch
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
