import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Utils/tab_controller.dart';

class RecipeBottomIntro {
  late TutorialCoachMark tutorialCoachMark;

  ///Recipe
  GlobalKey recipeBoxKey = GlobalKey();
  GlobalKey eventBoxKey = GlobalKey();
  GlobalKey treatBoxKey = GlobalKey();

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
              .recipeFilterValue(true);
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

    ///Recipe
    targets.add(
      TargetFocus(
          identify: "recipeBoxKey",
          keyTarget: recipeBoxKey,
          alignSkip: Alignment.topRight,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      StringConstraint.recipes,
                      style:
                          AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.recipeWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );

    ///Host Event
    targets.add(
      TargetFocus(
          identify: "eventBoxKey",
          keyTarget: eventBoxKey,
          alignSkip: Alignment.topRight,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      StringConstraint.events,
                      style:
                          AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.eventWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );

    ///Treats
    targets.add(
      TargetFocus(
          identify: "treatBoxKey",
          keyTarget: treatBoxKey,
          alignSkip: Alignment.topRight,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      StringConstraint.treats,
                      style:
                          AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.treatsWalkText,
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
