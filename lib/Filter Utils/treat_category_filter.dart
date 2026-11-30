import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Treats/model/entity/treat_category_entity.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class TreatsCategoryFilter extends StatefulWidget {
  const TreatsCategoryFilter(
      {Key? key,
        required this.list,
        required this.size,
        required this.selectedList})
      : super(key: key);

  final List<TreatCategoryList> list;
  final Size size;
  final List<String> selectedList;

  @override
  State<TreatsCategoryFilter> createState() => _TreatsCategoryFilterState();
}

class _TreatsCategoryFilterState extends State<TreatsCategoryFilter> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ListView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: widget.list.length,
        itemBuilder: (context, index) {
          return Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: size.height * 0.045,
                child: Checkbox(
                  activeColor: AppColors.appRedColor,
                  value: widget.selectedList.contains(widget.list[index].name.toString()) ==
                      true
                      ? true
                      : false,
                  onChanged: (bool? val) {
                    setState(() {
                      if (val == true) {
                        widget.selectedList.add(widget.list[index].name!.toString());
                      }
                      if (val == false) {
                        widget.selectedList.remove(widget.list[index].name!.toString());
                      }
                    });
                  },
                ),
              ),
              Flexible(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      if ((widget.selectedList.contains(widget.list[index].name.toString()) ==
                          true
                          ? true
                          : false) ==
                          false) {
                        widget.selectedList.add(widget.list[index].name!.toString());
                      } else {
                        widget.selectedList.remove(widget.list[index].name.toString());
                      }
                    });
                  },
                  child: Text(widget.list[index].name!.toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: widget.size.width * 0.04,
                        fontFamily: AppFont.latoRegular,
                        fontWeight: FontWeight.w500,
                      )),
                ),
              ),
            ],
          );
        });
  }
}
