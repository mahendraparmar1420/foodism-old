import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/main.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Constraint/string_constraint.dart';

class AccountIntro {
  late TutorialCoachMark tutorialCoachMark;

  GlobalKey searchKey = GlobalKey();
  GlobalKey pointsKey = GlobalKey();

  void createTutorial() {
    try {
      tutorialCoachMark = TutorialCoachMark(
        targets: _createTargets(),
        colorShadow: Colors.black54,
        textSkip: "SKIP",
        paddingFocus: 10,
        opacityShadow: 0.8,
        hideSkip: false,
        onFinish: () {
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, false);
        },
        onClickTarget: (target) {},
        onClickTargetWithTapPosition: (target, tapDetails) {},
        onClickOverlay: (target) {},
        onSkip: () {
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.profileTour, false);
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  showTutorial(BuildContext context) {
    tutorialCoachMark.show(context: context);
  }

  List<TargetFocus> _createTargets() {
    List<TargetFocus> targets = [];

    ///Search Bar
    targets.add(
      TargetFocus(
          identify: "searchKey",
          keyTarget: searchKey,
          alignSkip: Alignment.centerRight,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "Search",
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.searchWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );


    ///Point Bar
    targets.add(
      TargetFocus(
          identify: "pointsKey",
          keyTarget: pointsKey,
          alignSkip: Alignment.topRight,
          contents: [
            TargetContent(
              align: ContentAlign.top,
              builder: (context, controller) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "FLP Points",
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.pointsWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );

    return targets;
  }
}
