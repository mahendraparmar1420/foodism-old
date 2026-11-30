// import 'package:flutter/material.dart';
// import '../../../Constraint/color_constraint.dart';
// import '../../../Constraint/component_constraint.dart';
// import '../../../Constraint/font_constraint.dart';
//
// class QueList extends StatefulWidget {
//   const QueList(
//       {Key? key,
//       required this.list,
//       required this.size,
//       required this.selectedList,
//       this.que1,
//       this.que2,
//       this.que3,
//       this.singleCheckBox,
//       this.que3Check})
//       : super(key: key);
//
//   final String? que1;
//   final String? que2;
//   final String? que3;
//   final List<String> list;
//   final Size size;
//   final List<String> selectedList;
//   final bool? que3Check;
//   final bool? singleCheckBox;
//
//
//   @override
//   State<QueList> createState() => _QueListState();
// }
//
// class _QueListState extends State<QueList> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//           horizontal: widget.size.width * 0.07,
//           vertical: widget.size.width * 0.03),
//       child: Container(
//           child: Column(
//         children: [
//           Container(
//             child: RichText(
//               text: TextSpan(
//                 children: [
//                   TextSpan(
//                       text: widget.que1.toString(),
//                       style: B2BConstraint.B2BQueTextStyle(widget.size)),
//                   WidgetSpan(
//                       child: SizedBox(
//                     width: widget.size.width * 0.01, // your of space
//                   )),
//                   TextSpan(
//                       text: widget.que2.toString(),
//                       style: B2BConstraint.B2BQueTextStyle(widget.size)),
//                   TextSpan(
//                       text: widget.que3.toString(),
//                       style: B2BConstraint.B2BQueSmallTextStyle(widget.size)),
//                 ],
//               ),
//             ),
//           ),
//
//           ListView.builder(
//               shrinkWrap: true,
//               physics: BouncingScrollPhysics(),
//               itemCount: widget.list.length,
//               itemBuilder: (context, index) {
//                 return Row(
//                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Checkbox(
//                       activeColor: AppColors.appRedColor,
//                       value: widget.selectedList.contains(widget.list[index]) ==
//                               true
//                           ? true
//                           : false,
//                       onChanged: (bool? val) {
//                         print(val);
//                         setState(() {
//                           if (val == true) {
//                             print(widget.list[index]);
//                             print("X1");
//                             if(widget.singleCheckBox == true) {
//                               widget.selectedList.clear();
//                             }
//                               widget.selectedList.add(widget.list[index]);
//                           }
//                           if (val == false) {
//                             print("X2");
//                               widget.selectedList.remove(widget.list[index]);
//                           }
//                           // widget.selectedList[index];
//                         });
//                       },
//                     ), //Ch
//                     Text(widget.list[index].toString(),
//                         style: TextStyle(
//                           fontSize: widget.size.width * 0.04,
//                           fontFamily: AppFont.latoRegular,
//                           fontWeight: FontWeight.w500,
//                         )),
//                   ],
//                 );
//               }),
//           // ListView.builder(
//           //     shrinkWrap: true,
//           //     physics: BouncingScrollPhysics(),
//           //     itemCount: widget.list.length,
//           //     itemBuilder: (context, index) {
//           //       return Row(
//           //         // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //         children: [
//           //           Checkbox(
//           //             activeColor: AppColors.appRedColor,
//           //             value: widget.selectedList.contains(widget.list[index]) ==
//           //                     true
//           //                 ? true
//           //                 : false,
//           //             onChanged: (bool? val) {
//           //               print(val);
//           //               setState(() {
//           //                 if (val == true) {
//           //                   widget.selectedList.add(widget.selectedList[index]);
//           //                 }
//           //                 if (val == false) {
//           //                   widget.selectedList
//           //                       .remove(widget.selectedList[index]);
//           //                 }
//           //                 // widget.selectedList[index];
//           //               });
//           //             },
//           //           ), //Ch
//           //           Text(widget.list[index].toString(),
//           //               style: TextStyle(
//           //                 fontSize: widget.size.width * 0.04,
//           //                 fontFamily: AppFont.latoRegular,
//           //                 fontWeight: FontWeight.w500,
//           //               )),
//           //         ],
//           //       );
//           //     }),
//         ],
//       )),
//     );
//   }
// }
