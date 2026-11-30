import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../Constraint/shared_preferences_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/tab_controller.dart';

class DrawerIntro {
  late TutorialCoachMark tutorialCoachMark;

  GlobalKey draftRecipeKey = GlobalKey();
  GlobalKey myFavouritesKey = GlobalKey();
  GlobalKey fLPRecipeKey = GlobalKey();
  GlobalKey referEarnKey = GlobalKey();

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
          Navigator.pop(navigatorKey.currentContext!);
          Provider.of<AppWalkThroughChanger>(navigatorKey.currentContext!,
                  listen: false)
              .accountIntroValue(true);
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

    ///Draft Drawer
    targets.add(
      TargetFocus(
          identify: "draftRecipeKey",
          keyTarget: draftRecipeKey,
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
                      StringConstraint.drafts,
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.draftRecipeWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );

    ///My Favourites Drawer
    targets.add(
      TargetFocus(
          identify: "myFavouritesKey",
          keyTarget: myFavouritesKey,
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
                      StringConstraint.myFavourites,
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.myFavouritesWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );


    ///FLP Drawer
    targets.add(
      TargetFocus(
          identify: "fLPRecipeKey",
          keyTarget: fLPRecipeKey,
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
                      StringConstraint.flp,
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.fLPWalkText,
                      style: AppWalkThrough.appWalkTextStyle(context: context),
                    ),
                  ],
                );
              },
            ),
          ],
          shape: ShapeLightFocus.RRect),
    );

    ///Refer Earn Drawer
    targets.add(
      TargetFocus(
          identify: "referEarnKey",
          keyTarget: referEarnKey,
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
                      "Refer & Earn",
                      style: AppWalkThrough.appWalkHeadTextStyle(context: context),
                    ),
                    Text(
                      StringConstraint.referEarnWalkText,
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
