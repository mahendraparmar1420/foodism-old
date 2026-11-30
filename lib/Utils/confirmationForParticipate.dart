/// File Name : confirmationForParticipate.dart
/// Created by: Devrashi Dhamecha
/// Created Date : 16-SEPT-2022
/// Purpose : for Confirmation Participate

import 'package:flutter/material.dart';
import 'package:foodism/Screen/Login/login_screen.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/component_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Constraint/string_constraint.dart';
import 'addParticipateForm.dart';
import 'app_utils.dart';

confirmationParticipate(BuildContext context,int? eventId) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        Size size = MediaQuery.of(context).size;
        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.028, vertical: size.height * 0.35),
          child: Container(
              height: size.height * 0.19,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              child: LayoutBuilder(
                  builder: (context,constraint){
                    return Padding(
                      padding:  EdgeInsets.symmetric(vertical: constraint.maxHeight * 0.06,horizontal: constraint.maxWidth * 0.03),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Confirmation Registration
                          Text(StringConstraint.confirmRegistration,style: PopUpBottomSheet.popUpHeading(size),

                          ),

                          /// Confirmation Registration Content
                          Text(
                            StringConstraint.confirmRegistrationContent,
                            style: PopUpBottomSheet.popUpSubHeading(size: size),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ///Cancel Button
                              InkWell(
                                onTap: () {
                                  AppUtils.instance.popScreen(context);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.appRedColor),
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                                  height: constraint.maxHeight * 0.25,
                                  width: constraint.maxWidth * 0.27,
                                  child: Center(
                                    child: Text(
                                      StringConstraint.cancel,
                                      style: PopUpBottomSheet.popUpButtonText(size: size, color: AppColors.primaryColor),
                                    ),
                                  ),
                                ),
                              ),
                              ///Participate Submit Button
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                  addParticipateForm(context,eventId);
                                },
                                child: Padding(
                                  padding:  EdgeInsets.only(left: constraint.maxWidth * 0.04),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.appRedColor,
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                    height: constraint.maxHeight * 0.25,
                                    width: constraint.maxWidth * 0.27,
                                    child: Center(
                                      child: Text(
                                        StringConstraint.submitC,
                                        style: PopUpBottomSheet.popUpButtonText(size: size, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  }
              )
          ),
        );
      });
}












// /// File Name : confirmationForParticipate.dart
// /// Created by: Devrashi Dhamecha
// /// Created Date : 16-SEPT-2022
// /// Purpose : for Confirmation Participate
//
// import 'package:flutter/material.dart';
// import 'package:foodism/Screen/Login/login_screen.dart';
//
// import '../Constraint/color_constraint.dart';
// import '../Constraint/component_constraint.dart';
// import '../Constraint/font_constraint.dart';
// import '../Constraint/string_constraint.dart';
// import 'addParticipateForm.dart';
// import 'app_utils.dart';
//
// confirmationParticipate(BuildContext context,int? eventId) {
//   showModalBottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       context: context,
//       builder: (context) {
//         Size size = MediaQuery.of(context).size;
//         return Padding(
//           padding: EdgeInsets.symmetric(
//               horizontal: size.width * 0.028, vertical: size.height * 0.35),
//           child: Container(
//             height: size.height * 0.22,
//             decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.all(Radius.circular(15))),
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: size.width * 0.035,
//                   vertical: size.height * 0.017),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         StringConstraint.confirmRegistration,
//                         style: PopUpBottomSheet.popUpHeading(size),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: size.height * 0.02,
//                   ),
//                   Text(
//                     StringConstraint.confirmRegistrationContent,
//                     style: PopUpBottomSheet.popUpSubHeading(size: size),
//                   ),
//                   SizedBox(
//                     height: size.height * 0.02,
//                   ),
//                   Container(
//                     height: size.height*0.05,
//                     width: size.width*0.65,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         InkWell(
//                           onTap: () {
//                             AppUtils.instance.popScreen(context);
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 border: Border.all(color: AppColors.appRedColor),
//                                 borderRadius:
//                                 BorderRadius.all(Radius.circular(10))),
//                             height: size.height * 0.05,
//                             width: size.width * 0.3,
//                             child: Center(
//                               child: Text(
//                                 StringConstraint.cancel,
//                                 style: PopUpBottomSheet.popUpButtonText(size: size, color: AppColors.primaryColor),
//                               ),
//                             ),
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () {
//                             Navigator.pop(context);
//                             addParticipateForm(context,eventId);
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 color: AppColors.appRedColor,
//                                 borderRadius:
//                                 BorderRadius.all(Radius.circular(10))),
//                             height: size.height * 0.05,
//                             width: size.width * 0.3,
//                             child: Center(
//                               child: Text(
//                                 StringConstraint.submitC,
//                                 style: PopUpBottomSheet.popUpButtonText(size: size, color: Colors.white),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       });
// }
