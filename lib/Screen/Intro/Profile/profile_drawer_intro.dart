import 'package:flutter/material.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/tab_controller.dart';
import '../../Drawer/drawer_screen.dart';

class ProfileDrawerIntro {
  late TutorialCoachMark tutorialCoachMark;

  GlobalKey drawerKey = GlobalKey();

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
              .drawerIntroValue(true);
          AppUtils.instance.pushScreen(
              navigatorKey.currentContext!,
              DrawerScreen(
                userImage: getUserImage(),
                handleName: getUserHandler(),
                userName: getUserName(),
              ));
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
    targets.add(
      TargetFocus(
        identify: "drawerKey",
        keyTarget: drawerKey,
        alignSkip: Alignment.topLeft,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    "Side Menu",
                    style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                  ),
                  Text(
                    StringConstraint.drawerWalkText,
                    style: AppWalkThrough.appWalkTextStyle(context: context),
                  ),
                ],
              );
            },
          ),
        ],
          shape: ShapeLightFocus.Circle
      ),
    );

    return targets;
  }
}
