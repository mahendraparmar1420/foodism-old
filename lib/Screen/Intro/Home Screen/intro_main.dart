import 'package:flutter/material.dart';
import 'package:foodism/Utils/show_host_event_bottom_sheet.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/tab_controller.dart';

class MainIntro {
  late TutorialCoachMark tutorialCoachMark;

  ///Recipe
  GlobalKey floatingButtonKey = GlobalKey();
  GlobalKey recipeBoxKey = GlobalKey();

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
          Provider.of<AppWalkThroughChanger>(navigatorKey.currentContext!, listen: false).mainThreeTabChange(true);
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
    targets.add(
      TargetFocus(
        identify: "floatingButtonKey",
        keyTarget: floatingButtonKey,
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
                    "+ Plus",
                    style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                  ),
                  Text(
                    StringConstraint.plusWalkText,
                    style: AppWalkThrough.appWalkTextStyle(context: context),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
    return targets;
  }
}
