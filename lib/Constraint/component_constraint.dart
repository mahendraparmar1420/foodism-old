import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'font_constraint.dart';
import 'image_constraint.dart';

class ComponentConstraint {
  static BoxDecoration greyDecoration = BoxDecoration(
      borderRadius: BorderRadius.circular(10), color: Colors.grey.shade200);

  static BoxDecoration whiteDecoration = const BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(15),
      topRight: Radius.circular(15),
    ),
  );

  static BoxDecoration whiteBorderDecoration = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.grey.shade200));

  ///Header Text Style
  static headingTextStyle(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.055,
        fontFamily: AppFont.cooperMdBT,
        fontWeight: FontWeight.w500);
    return headerStyle;
  }

  ///Header Text Style
  static headerTextStyle(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.045,
        fontFamily: AppFont.latoSemiBold,
        fontWeight: FontWeight.w600);
    return headerStyle;
  }

  ///Steps Header Text Style
  static stepsHeaderText(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.04,
        fontFamily: AppFont.latoSemiBold,
        fontWeight: FontWeight.w600);
    return headerStyle;
  }

  ///SubHeader Text Style
  static subHeaderTextStyle(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.04,
        fontFamily: AppFont.latoRegular,
        color: AppColors.appFontColor,
        fontWeight: FontWeight.w500);
    return headerStyle;
  }

  static defaultHintTextStyle() {
    ///Hint TextStyle
    TextStyle hintStyle = TextStyle(
        fontFamily: AppFont.latoRegular,
        color: Colors.grey.shade600,
        fontWeight: FontWeight.w500);
    return hintStyle;
  }

  static editIcon(Size size) {
    ///Edit Icon
    Icon editIcon = Icon(
      Icons.edit,
      color: Colors.black,
      size: size.width * 0.055,
    );
    return editIcon;
  }

  ///SubHeader Black Text Style
  static subHeaderBlackTextStyle(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.04,
        fontFamily: AppFont.latoRegular,
        color: Colors.black,
        fontWeight: FontWeight.w500);
    return headerStyle;
  }

  ///Cooking Text Style
  static cookingTextStyle(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.05,
        fontFamily: AppFont.latoRegular,
        fontWeight: FontWeight.w500);
    return headerStyle;
  }

  ///Mins Text Style
  static minTextStyle(Size size) {
    TextStyle headerStyle = TextStyle(
        fontSize: size.width * 0.045,
        fontFamily: AppFont.latoSemiBold,
        fontWeight: FontWeight.w500);
    return headerStyle;
  }

  /// No Data Found TextStyle
  static noDataFoundStyle(Size size) {
    TextStyle noDataFoundStyle = TextStyle(
      fontSize: size.width * 0.06,
      fontFamily: AppFont.latoRegular,
    );
    return noDataFoundStyle;
  }

  /// all search page filter font
  static searchFilterTextStyle(Size size) {
    TextStyle searchFilter =
        TextStyle(fontFamily: AppFont.latoRegular, color: Colors.black);
    return searchFilter;
  }
}

/// Account & profile page
class ProfileConstraint {
  /// profile Handler Show Widget
  profileHandlerWidget({String? text, required Size size}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.004),
      child: Text(
        text ?? "",
        style: ProfileConstraint.profileHandlerTextStyle(size),
      ),
    );
  }

  /// profile Name Show Widget
  profileNameWidget({String? text, required Size size}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.000),
      child: Text(
        (text ?? "").toTitleCase(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: ProfileConstraint.profileNameTextStyle(size),
      ),
    );
  }

  /// profile About Show Widget
  profileAboutWidget({String? text, required Size size}) {
    return text == null
        ? const SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.symmetric(vertical: size.height * 0.005),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.justify,
              style: ProfileConstraint.profileAboutTextStyle(size),
            ),
          );
  }

  /// profile point Show Widget
  profilePointShowWidget(
      {required Size size, String? text, onTap, GlobalKey? key}) {
    return InkWell(
      key: key ?? GlobalKey(),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(top: size.height * 0.007),
        child: Row(children: [
          Icon(Icons.circle,
              size: size.width * 0.03, color: AppColors.primaryColor),
          Text(
            " $text ",
            style: ProfileConstraint.profilePointTextStyle(size),
          )
        ]),
      ),
    );
  }

  /// image Widget
  imageWidget({required Size size, String? image}) {
    // bool isErrorOccured = false;

    return ClipOval(
      child: AspectRatio(
        aspectRatio: 1,
        child: CachedNetworkImage(
          imageUrl: image!,
          fit: BoxFit.cover,
          placeholder: (context, url) => Center(
              child: CircularProgressIndicator(
            color: AppColors.primaryColor,
          )),
          errorWidget: (context, url, error) => Image.asset(
            ImageConstraint.prPic,
          ),
        ),
      ),
    );
  }

  /// Know More Widget
  knowMoreWidget(Size size) {
    return Padding(
      padding: EdgeInsets.only(bottom: size.height * 0.000),
      child: Text(
        "Know More",
        style: ProfileConstraint.profileKnowMoreTextStyle(size),
      ),
    );
  }

  /// Name TextStyle
  static profileNameTextStyle(Size size) {
    TextStyle profileNameStyle = TextStyle(
        color: Colors.black,
        fontFamily: AppFont.cooperMdBT,
        fontSize: size.width * 0.045);
    return profileNameStyle;
  }

  /// profile handler
  static profileHandlerTextStyle(Size size) {
    TextStyle profileHandlerStyle = TextStyle(
        color: Colors.black54,
        fontSize: size.width * 0.04,
        fontFamily: AppFont.latoRegular);
    return profileHandlerStyle;
  }

  /// profile about
  static profileAboutTextStyle(Size size) {
    TextStyle profileAboutStyle = TextStyle(
        fontFamily: AppFont.latoRegular,
        color: Colors.black,
        fontSize: size.width * 0.04);
    return profileAboutStyle;
  }

  /// profile Know More
  static profileKnowMoreTextStyle(Size size) {
    TextStyle profileKnowMoreStyle = TextStyle(
        color: Colors.black54,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.035);
    return profileKnowMoreStyle;
  }

  /// profile point
  static profilePointTextStyle(Size size) {
    TextStyle profilePointStyle = TextStyle(
        color: AppColors.primaryColor,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.035,
        fontWeight: FontWeight.w700);
    return profilePointStyle;
  }

  /// profile subscribe & following
  static profileSubsFollowTextStyle(Size size) {
    TextStyle profileSubscribeStyle = TextStyle(
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.045,
        color: Colors.black87,
        fontWeight: FontWeight.w600);
    return profileSubscribeStyle;
  }

  /// profile recipe & event tab controller 0
  static profileRecEventZeroTextStyle(Size size) {
    TextStyle profileRecEventStyle = TextStyle(
        color: AppColors.appRedColor,
        fontSize: size.width * 0.03,
        fontFamily: AppFont.latoBold);
    return profileRecEventStyle;
  }

  /// profile recipe & event tab controller 1
  static profileRecEventOneTextStyle(Size size) {
    TextStyle profileRecEventStyle = TextStyle(
        color: Colors.black,
        fontSize: size.width * 0.03,
        fontFamily: AppFont.latoBold);
    return profileRecEventStyle;
  }

  /// profile recipe name
  static profileRecipeNameTextStyle(Size size) {
    TextStyle profileRecipeNameStyle =
        TextStyle(fontFamily: AppFont.cooperMdBT, fontSize: size.width * 0.045);
    return profileRecipeNameStyle;
  }

  /// Search Hint Style
  static searchHintTextStyle(Size size) {
    TextStyle profileKnowMoreStyle = TextStyle(
        color: Colors.black54,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.045);
    return profileKnowMoreStyle;
  }

  ///Search Text Style
  static searchTextStyle(Size size) {
    TextStyle profileKnowMoreStyle = TextStyle(
        color: Colors.black,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.045);
    return profileKnowMoreStyle;
  }

  /// TextField Hint Style
  static textFieldHintTextStyle(Size size) {
    TextStyle profileKnowMoreStyle = TextStyle(
        color: Colors.black54,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.045);
    return profileKnowMoreStyle;
  }

  ///TextField Text Style
  static textFieldTextStyle(Size size) {
    TextStyle profileKnowMoreStyle = TextStyle(
        color: Colors.black,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.045);
    return profileKnowMoreStyle;
  }

  /// profile detail page all other heading
  static profileOtherHeadingTextStyle(Size size) {
    TextStyle profileOtherHeadingStyle = TextStyle(
      fontFamily: AppFont.latoBold,
      fontSize: size.width * 0.045,
    );
    return profileOtherHeadingStyle;
  }

  /// profile detail page heading data
  static profileOtherHeadingDataTextStyle(Size size) {
    TextStyle profileOtherHeadingDataStyle = TextStyle(
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.037,
        fontWeight: FontWeight.w500);
    return profileOtherHeadingDataStyle;
  }
}

/// B2B
class B2BConstraint {
  static b2BQueTextStyle(Size size) {
    TextStyle b2BQueTextStyle = TextStyle(
      fontSize: size.width * 0.04,
      fontFamily: AppFont.latoSemiBold,
      color: AppColors.textFontColor1,
    );
    return b2BQueTextStyle;
  }

  static b2BQueSmallTextStyle(Size size) {
    TextStyle b2BQueSmallStyle = TextStyle(
      fontSize: size.width * 0.04,
      fontFamily: AppFont.latoRegular,
      color: AppColors.fontColor,
    );
    return b2BQueSmallStyle;
  }
}

/// Direct Message Module
class DirectMessageConstraint {
  static directMessageTopText(Size size) {
    TextStyle textStyle = TextStyle(
        fontSize: size.width * 0.05,
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontFamily: AppFont.loraRegular,
        //   decoration: TextDecoration.underline,
        decorationColor: AppColors.appRedColor);
    return textStyle;
  }

  static directMessageMiddleText(Size size) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.041,
      color: Colors.black,
// fontWeight: FontWeight.w600,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }

  static directMessageButtonText({required Size size, required Color color}) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.035,
      color: color,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }

  /// chatted list text component
  static chattedMessageNameText(Size size) {
    TextStyle textStyle = TextStyle(
        fontFamily: AppFont.latoBold,
        fontSize: size.width * 0.045,
        color: AppColors.textFontColor1);
    return textStyle;
  }

  /// chatted list msg component
  static chattedMessageMsgText(Size size) {
    TextStyle textStyle = TextStyle(
      fontFamily: AppFont.latoRegular,
      fontSize: size.width * 0.035,

      //  color: AppColors.fontColor
    );
    return textStyle;
  }

  /// chatted list time component
  static chattedMessageTimeText(Size size) {
    TextStyle textStyle = TextStyle(
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.032,
        color: AppColors.fontColor);
    return textStyle;
  }
}

class PopUpBottomSheet {
  static popUpHeading(Size size) {
    TextStyle textStyle = TextStyle(
        fontSize: size.width * 0.05,
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontFamily: AppFont.loraRegular,
        decoration: TextDecoration.underline,
        decorationColor: AppColors.appRedColor);
    return textStyle;
  }

  static popUpButtonText({required Size size, required Color color}) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.041,
      color: color,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }

  static popUpSubHeading({required Size size}) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.041,
      color: Colors.black,
// fontWeight: FontWeight.w600,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }

  static popUpTextStyle(Size size) {
    TextStyle profileKnowMoreStyle = TextStyle(
        color: Colors.black,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.045);
    return profileKnowMoreStyle;
  }
}

class RefreshIndicatorClass {
  static refreshIndicatorFooter() {
    ClassicFooter refreshIndicatorFooter = ClassicFooter(
      iconPos: IconPosition.top,
      outerBuilder: (child) {
        return SizedBox(
          width: 80.0,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.appRedColor),
          ),
        );
      },
    );
    return refreshIndicatorFooter;
  }

  static refreshIndicatorHeader() {
    ClassicHeader refreshIndicatorHeader = ClassicHeader(
      iconPos: IconPosition.top,
      outerBuilder: (child) {
        return const SizedBox(
          width: 80.0,
          child: Text(""),
        );
      },
    );
    return refreshIndicatorHeader;
  }

  static refreshIndicatorText(context) {
    TextStyle textStyle = TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.04,
      color: AppColors.appRedColor,
// fontWeight: FontWeight.w600,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }
}

class AppBarShow {
  static appBarShow({required Color color}) {
    PreferredSize preSize = PreferredSize(
        preferredSize: const Size.fromHeight(0.0),
        child: AppBar(
          elevation: 0,
          backgroundColor: color,
          automaticallyImplyLeading: false, // hides leading widget
        ));
    return preSize;
  }
}

class NotificationWidget {
  ///NotificationHeading
  static notificationHeading({required Size size, required Color color}) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.045,
      color: color,
      fontFamily: AppFont.latoSemiBold,
    );
    return textStyle;
  }

  ///Notification SubHeading
  static notificationSubHeading({required Size size, required Color color}) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.041,
      color: color,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }

  ///Notification SubHeading
  static notificationTime({required Size size}) {
    TextStyle textStyle = TextStyle(
      fontSize: size.width * 0.035,
      color: Colors.grey.shade600,
      fontFamily: AppFont.latoRegular,
    );
    return textStyle;
  }
}

class TreatController {
  static profileNameTextStyle(Size size) {
    TextStyle profileNameStyle = TextStyle(
        color: Colors.white,
        fontFamily: AppFont.cooperMdBT,
        fontSize: size.width * 0.05);
    return profileNameStyle;
  }

  static videoCategoryTextStyle(Size size) {
    TextStyle profileNameStyle = TextStyle(
        color: Colors.white70,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.045);
    return profileNameStyle;
  }

  static locationTextStyle(Size size) {
    TextStyle profileNameStyle = TextStyle(
        color: Colors.black54,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.035);
    return profileNameStyle;
  }

  static marqueeLocationTextStyle(Size size) {
    TextStyle profileNameStyle = TextStyle(
        color: Colors.black54,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.035);
    return profileNameStyle;
  }
}

class BrandControllerTheme {
  static brandName(Size size, Color color) {
    TextStyle brandName = TextStyle(
      fontFamily: AppFont.latoRegular,
      color: color,
      fontSize: size.width * 0.045,
    );
    return brandName;
  }

  static brandDetails(Size size) {
    TextStyle brandDetails =
        TextStyle(fontFamily: AppFont.latoRegular, fontSize: size.width * 0.04);
    return brandDetails;
  }
}

class FlpConstraint {
  static flpBigHeaderTextStyle(Size size) {
    TextStyle bigHeaderStyle = TextStyle(
      fontSize: size.width * 0.062,
      fontFamily: AppFont.cooperMdBT,
    );
    return bigHeaderStyle;
  }

  static flpSmallHeaderTextStyle(Size size, Color color) {
    TextStyle smallHeaderStyle = TextStyle(
        fontSize: size.width * 0.042,
        fontFamily: AppFont.latoRegular,
        color: color);
    return smallHeaderStyle;
  }

  static youAreEligibleButtonTextStyle(Size size, Color color) {
    TextStyle youAreEligibleButtonStyle = TextStyle(
        letterSpacing: 1.0,
        color: color,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.05,
        fontWeight: FontWeight.w500);
    return youAreEligibleButtonStyle;
  }

  static foodismPointTextStyle(Size size, Color color) {
    TextStyle foodismPointTextStyle = TextStyle(
        letterSpacing: 1.0,
        color: color,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.05,
        fontWeight: FontWeight.w500);
    return foodismPointTextStyle;
  }

  static checkCircleTextStyle(Size size) {
    TextStyle checkCircleStyle =
        TextStyle(color: Colors.white, fontSize: size.width * 0.05);
    return checkCircleStyle;
  }

  static accountTypeTextStyle(Size size) {
    TextStyle accountTypeStyle = TextStyle(
      fontSize: size.width * 0.045,
      fontFamily: AppFont.latoRegular,
      fontWeight: FontWeight.w500,
    );
    return accountTypeStyle;
  }

  static flpTextHeader({required Size size, required Color color}) {
    TextStyle textStyle = TextStyle(
        color: color,
        fontFamily: AppFont.latoSemiBold,
        fontSize: size.width * 0.042);
    return textStyle;
  }

  static flpText({required Size size, required Color color}) {
    TextStyle textStyle = TextStyle(
        color: color,
        fontFamily: AppFont.latoRegular,
        fontSize: size.width * 0.04);
    return textStyle;
  }
}

class AppWalkThrough {
  static appWalkTextStyle({required BuildContext context}) {
    TextStyle textStyle = TextStyle(
        fontSize: MediaQuery.of(context).size.width * 0.045,
        color: Colors.white,
        fontFamily: AppFont.latoRegular,
        fontWeight: FontWeight.w500);
    return textStyle;
  }

  static appWalkHeadTextStyle({required BuildContext context}) {
    TextStyle textStyle = TextStyle(
        fontSize: MediaQuery.of(context).size.width * 0.05,
        color: Colors.white,
        fontFamily: AppFont.latoSemiBold,
        fontWeight: FontWeight.w600);
    return textStyle;
  }
}
