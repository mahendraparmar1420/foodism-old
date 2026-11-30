import 'package:animate_icons/animate_icons.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../Constraint/font_constraint.dart';

class BottomSheetHeader extends StatelessWidget {
  BottomSheetHeader({
    Key? key,
    required this.size,
    required this.onTap,
    required this.text,
    this.showFilterIcon,  this.onFilterTapped,
  }) : super(key: key);

  final Size size;
  final GestureTapCallback onTap;
  final GestureTapCallback? onFilterTapped;

  final String text;
  final bool? showFilterIcon;
  late AnimateIconController c1;

  @override
  Widget build(BuildContext context) {
    c1 = AnimateIconController();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
      child: SizedBox(
        height: size.height * 0.08,
        width: size.width,
        child: LayoutBuilder(builder: (context, constraint) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: TextStyle(
                    fontFamily: AppFont.cooperMdBT,
                    fontWeight: FontWeight.w500,

                    fontSize: constraint.maxWidth * 0.055),
              ),
              Container(
                child: Row(
                  children: [
                    Visibility(
                      visible: showFilterIcon == true ? true : false,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: constraint.maxWidth * 0.01),
                        child: AnimateIcons(
                          startIcon: Icons.filter_alt_off,
                          endIcon: Icons.filter_alt_off,
                          onStartIconPress: () {
                            onFilterTapped!();
                            "All Filters Cleared!!!".showToast(context);
                            return true;
                          },
                          onEndIconPress: () {
                            onFilterTapped!();
                            "All Filters Cleared!!!".showToast(context);
                            return true;
                          },
                          controller: c1,
                          startIconColor: Colors.black,
                          endIconColor: Colors.black,
                          size: size.width * 0.08,
                        ),
                      ),
                    ),



                    InkWell(
                        onTap: onTap,
                        child: Icon(
                          Icons.close,
                          size: constraint.maxWidth * 0.1,
                        )),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
