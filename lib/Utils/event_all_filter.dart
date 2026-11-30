import 'package:flutter/material.dart';
import 'package:foodism/Screen/Search/search_screen.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class EventAllFilter extends StatefulWidget {
  EventAllFilter({Key? key,required this.size, required  this.list}) : super(key: key);

  final List<String> list;
  final Size size;

  @override
  State<EventAllFilter> createState() => _EventAllFilterState();
}

class _EventAllFilterState extends State<EventAllFilter> {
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
                  groupValue: allFilter,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      allFilter = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
              ),
              InkWell(
                onTap: (){
                  setState(() {
                    allFilter = index;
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
