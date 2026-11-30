import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';

class FollowButton extends StatelessWidget {
  const FollowButton({
    Key? key,
    required this.onTap,
    required this.text,
  }) : super(key: key);
  final GestureTapCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          primary: AppColors.appRedColor,
          backgroundColor:Colors.white,
          side: BorderSide(
              color: AppColors.appRedColor.withOpacity(0.5), width: 1)),
      child: Text(
        text,
        style: TextStyle(fontFamily: AppFont.poppins),
      ),
    );
  }
}

// class FollowButton extends StatelessWidget {
//   const FollowButton({
//     Key? key,
//     required this.onTap,
//     required this.text,
//   }) : super(key: key);
//   final GestureTapCallback onTap;
//   final String text;
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 8.0),
//           child: Text(
//             text,
//             style: TextStyle(
//                 fontFamily: AppFont.poppins, color: Colors.white),
//           ),
//         ),
//         decoration: BoxDecoration(
//             color: AppColors.primaryColor,
//             borderRadius: BorderRadius.circular(20)),),
//     );
//   }
// }




// class UnfollowButton extends StatelessWidget {
//   const UnfollowButton({
//     Key? key,
//     required this.onTap,
//     required this.text,
//   }) : super(key: key);
//   final GestureTapCallback onTap;
//   final String text;
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 3.0,horizontal: 8.0),
//           child: Text(
//             text,
//             style: TextStyle(fontFamily: AppFont.poppins,color: Colors.white),
//           ),
//         ),
//         decoration: BoxDecoration(
//             color: Colors.black,
//             borderRadius: BorderRadius.circular(20)),),
//     );
//   }
// }

class UnfollowButton extends StatelessWidget {
  const UnfollowButton({
    Key? key,
    required this.onTap,
    required this.text,
  }) : super(key: key);
  final GestureTapCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          primary: Colors.white,
          backgroundColor: Colors.black,
          ),
      child: Text(
        text,
        style: TextStyle(fontFamily: AppFont.poppins),
      ),
    );
  }
}



class ViewMoreButton extends StatelessWidget {
  const ViewMoreButton({
    Key? key,
    required this.onTap,
    required this.text,
  }) : super(key: key);
  final GestureTapCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          primary: AppColors.appRedColor,
          backgroundColor: AppColors.appRedColor,
          side: BorderSide(
              color: AppColors.appRedColor.withOpacity(0.5), width: 1)),
      child: Text(
        text,
        style: TextStyle(fontFamily: AppFont.poppins, color: Colors.white),
      ),
    );
  }
}
