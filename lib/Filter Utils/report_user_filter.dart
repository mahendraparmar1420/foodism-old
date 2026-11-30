import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Screen/Home_screen/Helper/showProfileWidget.dart';

class ReportUserFilter extends StatefulWidget {
  ReportUserFilter({Key? key, required this.size, required this.list})
      : super(key: key);

  final List<String> list;
  final Size size;

  @override
  State<ReportUserFilter> createState() => _ReportUserFilterState();
}

class _ReportUserFilterState extends State<ReportUserFilter> {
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
                child: Radio(
                  value: index,
                  groupValue: reportUser,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      reportUser = value as int;
                    });
                  },
                  autofocus: true,
                  activeColor: AppColors.appRedColor,
                ),
              ),
              InkWell(
                onTap: (){
                  setState((){
                  reportUser = index;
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
