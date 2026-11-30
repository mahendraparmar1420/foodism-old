import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Helper/recipe_view_detailed.dart';

import '../../Home_screen/Events/particular_event_view.dart';
import '../../Home_screen/Treats/model/entity/vlog_list_reponse.dart';
import '../../Home_screen/Treats/treat_detailed.dart';
import '../../Profile View/user_profile_view.dart';

class SearchOpenContainerWrapper extends StatelessWidget {
  const SearchOpenContainerWrapper(
      {super.key,
      required this.closedBuilder,
      required this.transitionType,
      required this.onClosed,
      this.type,
      this.recipeName,
      this.recipeId,
      this.treatList,
      required this.path,
      this.url,
      this.index,
      this.number,
      this.totalTreat,
      this.profileName,
      this.value,
      this.profileId,
      this.slug,
      this.eventTitle,
      this.treatName,
      this.treatId});

  final CloseContainerBuilder closedBuilder;
  final ContainerTransitionType transitionType;
  final ClosedCallback<bool?> onClosed;
  final String? type;
  final String? recipeName;
  final String? recipeId;
  final String path;
  final List<TreatListData>? treatList;
  final index;
  final String? url;
  final int? number;
  final int? totalTreat;
  final String? profileName;
  final String? profileId;
  final String? value;
  final String? slug;
  final String? eventTitle;
  final String? treatId;
  final String? treatName;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.0,
      child: OpenContainer<bool>(
        transitionType: transitionType,
        //  closedShape: const RoundedRectangleBorder(),
        closedElevation: 0.0,

        transitionDuration: const Duration(milliseconds: 500),
        openBuilder: (BuildContext context, VoidCallback _) {
          return path == "Recipe"
              ? RecipeViewDetailed(
                  type: type!,
                  recipeName: recipeName!,
                  recipeId: recipeId!,
                )
              : path == "Events"
                  ? EventViewScreen(
                      slug: slug!,
                      title: eventTitle!,
                    )
                  : path == "Treats"
                      ? TreatDetailed(
                          treatId: treatId!,
                          treatName: treatName!,
                        )
                      : path == "Profile"
                          ? UserProfileView(
                              profileName: profileName.toString(),
                              id: profileId.toString(),
                              value: value.toString())
                          : RecipeViewDetailed(
                              type: type!,
                              recipeName: recipeName!,
                              recipeId: recipeId!,
                            );
        },
        onClosed: onClosed,
        tappable: false,
        closedBuilder: closedBuilder,
      ),
    );
  }
}
