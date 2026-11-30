import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/image_constraint.dart';

ShowImageProfile(String url) {
    return AspectRatio(
      aspectRatio: 1,
      child: url == "" ? Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [BoxShadow(
              color: Colors.black,
              blurRadius: 10.0,
            ),
            ]
          // border: Border.all(color: Colors.black26)
        ),
        child: Image.asset(
          ImageConstraint.prPic,
          // fit: BoxFit.,
          fit: BoxFit.fill,
        ),
      ) : CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (context, url) =>
            Image.asset(
              ImageConstraint.prPic,
              fit: BoxFit.fill,
            ),
        errorWidget: (context, url, error) =>
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [BoxShadow(
                    color: Colors.black,
                    blurRadius: 10.0,
                  ),
                  ]
                // border: Border.all(color: Colors.black26)
              ),
              child: Image.asset(
                ImageConstraint.prPic,
                // fit: BoxFit.,
                fit: BoxFit.fill,
              ),
            ),
      ),
    );
  //   Image.network(
  //   url,
  //   fit: BoxFit.cover,
  //   loadingBuilder:
  //       (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
  //     if (loadingProgress == null) {
  //       return child;
  //     }
  //
  //     /// If Data Loading then Showing this
  //     return Center(
  //       child: CircularProgressIndicator(
  //         color: AppColors.primaryColor,
  //       ),
  //     );
  //   },
  //
  //   /// If Image Network URL Not Found then Show this
  //   errorBuilder: (context, url, error) => Container(
  //     decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(10),
  //         border: Border.all(color: Colors.black26)),
  //     child: Image.asset(
  //       ImageConstraint.prPic,
  //       // fit: BoxFit.,
  //       // fit: BoxFit.fill,
  //     ),
  //   ),
  // );
}

ShowParticipateImage(String url) {
  return ClipOval(
    child: CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(child: Center(child: CircularProgressIndicator(color: AppColors.primaryColor,))),
      errorWidget: (context, url, error) => Image.asset(
        ImageConstraint.prPic,
        // fit: BoxFit.,
        // fit: BoxFit.fill,
      ),
    ),
  );
}
