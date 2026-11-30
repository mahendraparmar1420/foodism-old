import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/main.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/shared_preferences_constraint.dart';

class ThreeDotsWalk {
  late TutorialCoachMark tutorialCoachMark;

  ///Three Dots
  GlobalKey threeDotsIntro = GlobalKey();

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
              .setBool(SharedPrefConstraint.recipeTour, false);
        },
        onClickTarget: (target) {},
        onClickTargetWithTapPosition: (target, tapDetails) {},
        onClickOverlay: (target) {},
        onSkip: () {
          SharedPref.localStorage
              .setBool(SharedPrefConstraint.recipeTour, false);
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

    ///three Dots Intro Tour
    targets.add(
      TargetFocus(
          identify: "threeDotsIntro",
          keyTarget: threeDotsIntro,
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
                      "User Options",
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.threeDotWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          // radius: 1,
          shape: ShapeLightFocus.Circle),
    );

    return targets;
  }
}
