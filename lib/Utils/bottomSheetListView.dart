import 'package:flutter/material.dart';

import '../Constraint/font_constraint.dart';

class BottomSheetListView extends StatefulWidget {
  const BottomSheetListView({
    Key? key,
    required this.list,
    required this.size,
    required this.onTap,
  }) : super(key: key);

  final List<String> list;
  final Size size;
  final GestureTapCallback onTap;

  @override
  State<BottomSheetListView> createState() => _BottomSheetListViewState();
}

class _BottomSheetListViewState extends State<BottomSheetListView> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        itemCount: widget.list.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: widget.onTap,
            child: Padding(
              padding: EdgeInsets.only(left: widget.size.width * 0.04),
              child: Text(widget.list[index],
                  style: TextStyle(
                    fontSize: widget.size.width * 0.04,
                    fontFamily: AppFont.latoRegular,
                    fontWeight: FontWeight.w500,
                  )),
            ),
          );
        });
  }
}
