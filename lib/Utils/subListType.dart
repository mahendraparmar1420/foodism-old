import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/diet_category_response.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class SubListType extends StatefulWidget {
   const SubListType({Key? key, required this.list, required this.size, required this.selectedList}) : super(key: key);

  final List<String> list;
  final Size size;
  final List<String> selectedList;

  @override
  State<SubListType> createState() => _SubListTypeState();
}

class _SubListTypeState extends State<SubListType> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ListView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        itemCount: widget.list.length,
        itemBuilder: (context, index) {
          return Row(
            children: [
              SizedBox(
                height: size.height * 0.045,
                child: Checkbox(
                  activeColor: AppColors.appRedColor,
                  value: widget.selectedList.contains(widget.list[index]) == true ? true : false,
                  onChanged: (bool? val) {
                    print(val);
                    setState(() {
                      if(val == true)
                      {
                        widget.selectedList.add(widget.list[index]);
                      }
                      if(val == false)
                      {
                        widget.selectedList.remove(widget.list[index]);
                      }
                      // widget.selectedList[index];
                    });
                  },
                ),
              ),
              InkWell(
                onTap: (){
                  setState((){
                  if((widget.selectedList.contains(widget.list[index]) == true ? true : false) == false)
                  {
                    widget.selectedList.add(widget.list[index]);
                  }
                  else
                  {
                    widget.selectedList.remove(widget.list[index]);
                  }
                  });
                },
                child: Text(widget.list[index],
                    style: TextStyle(
                      fontSize: widget.size.width * 0.04,
                      fontFamily: AppFont.latoRegular,
                      fontWeight: FontWeight.w500,
                    )),
              ),
               //Ch
            ],
          );
        });
  }
}
