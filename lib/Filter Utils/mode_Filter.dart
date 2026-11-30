import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Screen/Home_screen/Events/model/entity/modeFilterValue.dart';

class ModeFilter extends StatefulWidget {
  const ModeFilter({Key? key, required this.list, required this.size, required this.selectedList}) : super(key: key);

  final List<ModeFilterValue> list;
  final Size size;
  final List<String> selectedList;

  @override
  State<ModeFilter> createState() => _ModeFilterState();
}

class _ModeFilterState extends State<ModeFilter> {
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
                  value: widget.selectedList.contains(widget.list[index].value) == true ? true : false,
                  onChanged: (bool? val) {
                    print(val);
                    setState(() {
                      if(val == true)
                      {
                        widget.selectedList.add(widget.list[index].value!);
                      }
                      if(val == false)
                      {
                        widget.selectedList.remove(widget.list[index].value!);
                      }
                      // widget.selectedList[index];
                    });
                  },
                ),
              ), //Ch
              InkWell(
                onTap: (){
                  setState((){
                    if((widget.selectedList.contains(widget.list[index].value) == true ? true : false) == false)
                    {
                      widget.selectedList.add(widget.list[index].value!);
                    }
                    else{
                      widget.selectedList.remove(widget.list[index].value!);
                    }
                  });
                },
                child: Text(widget.list[index].name.toString(),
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
