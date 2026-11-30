import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Screen/Home_screen/Events/events_screen.dart';

class SubRadioListType extends StatefulWidget {
   SubRadioListType({Key? key,required this.size, required  this.list, required this.data}) : super(key: key);

  final List<String> list;
  final Size size;
  int? data;

  @override
  State<SubRadioListType> createState() => _SubRadioListTypeState();
}

class _SubRadioListTypeState extends State<SubRadioListType> {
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
                  groupValue: eventSort,
                  onChanged: (value) {
                    print(value);
                   setState(() {
                     eventSort = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
              ),
              InkWell(
                onTap: (){
                  setState(() {
                    eventSort = index;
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
