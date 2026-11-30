import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Utils/tab_controller.dart';

class FilterIntro {
  late TutorialCoachMark tutorialCoachMark;

  ///Recipe
  GlobalKey recipeFilterBoxKey = GlobalKey();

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
          Provider.of<AppWalkThroughChanger>(navigatorKey.currentContext!,
                  listen: false)
              .notificationFilterValue(true);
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

    ///Recipe Filter
    targets.add(
      TargetFocus(
          identify: "recipeFilterBoxKey",
          keyTarget: recipeFilterBoxKey,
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
                      StringConstraint.filter,
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.recipeFilterWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.Circle),
    );

    return targets;
  }
}
