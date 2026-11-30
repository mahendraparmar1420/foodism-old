import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Helper/recipe_view_detailed.dart';
import 'package:foodism/Screen/Home_screen/Helper/view_recipe_image.dart';

import '../../Account/model/entity/me_response.dart';
import '../../Followers Screen/followers_screen.dart';
import '../../Profile View/user_profile_view.dart';
import '../../View Full Profile/view_full_profile.dart';
import '../Events/event_participate_screen.dart';
import '../Events/particular_event_view.dart';
import '../Treats/treat_detailed.dart';

class OpenContainerWrapper extends StatelessWidget {
  const OpenContainerWrapper({
    required this.closedBuilder,
    required this.transitionType,
    required this.onClosed,
    this.type,
    this.recipeName,
    this.recipeId,
    required this.path,
    this.profileName,
    this.value,
    this.profileId,
    this.slug,
    this.eventTitle,
    this.meData,
    this.followCount,
    this.subscribeCount,
    this.whereCome,
    this.subscribeId,
    this.treatId,
    this.treatName,
    this.pointValue,
    this.rootValue,
    this.coverPhoto,
    this.eventID,
  });

  final CloseContainerBuilder closedBuilder;
  final ContainerTransitionType transitionType;
  final ClosedCallback<bool?> onClosed;
  final String? type;
  final String? recipeName;
  final String? recipeId;
  final String path;

  final String? eventID;
  final String? profileName;
  final String? profileId;
  final String? value;
  final String? slug;
  final String? eventTitle;
  final MeData? meData;
  final int? followCount;
  final int? subscribeCount;
  final String? whereCome;
  final String? subscribeId;
  final String? treatId;
  final String? treatName;
  final String? rootValue;
  final String? pointValue;
  final String? coverPhoto;

  @override
  Widget build(BuildContext context) {
    return OpenContainer<bool>(
      transitionType: transitionType,
      middleColor: Colors.white,
      closedElevation: 0.0,
      openElevation: 0.0,
      closedColor: Colors.transparent,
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
                    ? TreatDetailed(treatId: treatId!, treatName: treatName!)
                    :
                    // TreatVideoDetailed(
                    //   treatList: treatList!,
                    //   totalTreat: totalTreat!,
                    //   index: index,
                    //   videoUrl: url!,//"${StringConstraint.s3ImageURL}/${vlogListMain[index].videoDetails!.file!.isEmpty ? "" : "${vlogListMain[index].videoDetails!.file == "" || vlogListMain[index].videoDetails!.file == null || vlogListMain[index].videoDetails!.file == "null" ? "" : vlogListMain[index].videoDetails!.file == "/" ? vlogListMain[index].videoDetails!.file!.substring(1, vlogListMain[index].videoDetails!.file!.length) : vlogListMain[index].videoDetails!.file!}"}", totalTreat: total,
                    //   pageNumber:  number!, //pageCount,
                    //   userId: "",
                    // )
                    path == "Profile"
                        ? UserProfileView(
                            profileName: profileName.toString(),
                            id: profileId.toString(),
                            value: value.toString())
                        : path == "UserProfile"
                            ? ViewFullProfile(
                                pointValue: pointValue,
                                rootValue: rootValue,
                                subscribeCount: subscribeCount!,
                                followCount: followCount!,
                                meData: meData!,
                                whereCome: whereCome!,
                              )
                            : path == "Subscriber"
                                ? SubScribeScreen(
                                    id: subscribeId!,
                                  )
                                : path == "ViewImage"
                                    ? ViewRecipeImage(
                                        image: coverPhoto.toString(),
                                        name: recipeName.toString(),
                                      )
                                    : path == "Events"
                                        ? EventViewScreen(
                                            slug: slug!,
                                            title: eventTitle!,
                                          )
                                        : path == "Treats"
                                            ? TreatDetailed(
                                                treatId: treatId!,
                                                treatName: treatName!)
                                            :
                                            // TreatVideoDetailed(
                                            //   treatList: treatList!,
                                            //   totalTreat: totalTreat!,
                                            //   index: index,
                                            //   videoUrl: url!,//"${StringConstraint.s3ImageURL}/${vlogListMain[index].videoDetails!.file!.isEmpty ? "" : "${vlogListMain[index].videoDetails!.file == "" || vlogListMain[index].videoDetails!.file == null || vlogListMain[index].videoDetails!.file == "null" ? "" : vlogListMain[index].videoDetails!.file == "/" ? vlogListMain[index].videoDetails!.file!.substring(1, vlogListMain[index].videoDetails!.file!.length) : vlogListMain[index].videoDetails!.file!}"}", totalTreat: total,
                                            //   pageNumber:  number!, //pageCount,
                                            //   userId: "",
                                            // )
                                            path == "Profile"
                                                ? UserProfileView(
                                                    profileName:
                                                        profileName.toString(),
                                                    id: profileId.toString(),
                                                    value: value.toString())
                                                : path == "UserProfile"
                                                    ? ViewFullProfile(
                                                        rootValue: rootValue,
                                                        pointValue: pointValue,
                                                        subscribeCount:
                                                            subscribeCount!,
                                                        followCount:
                                                            followCount!,
                                                        meData: meData!,
                                                        whereCome: whereCome!,
                                                      )
                                                    : path == "Subscriber"
                                                        ? SubScribeScreen(
                                                            id: subscribeId!,
                                                          )
                                                        : path == "ViewImage"
                                                            ? ViewRecipeImage(
                                                                image: coverPhoto
                                                                    .toString(),
                                                                name: recipeName
                                                                    .toString(),
                                                              )
                                                            : path ==
                                                                    "ParticipateUserList"
                                                                ? EventParticipateScreen(
                                                                    id: eventID
                                                                        .toString(),
                                                                  )
                                                                : RecipeViewDetailed(
                                                                    type: type!,
                                                                    recipeName:
                                                                        recipeName!,
                                                                    recipeId:
                                                                        recipeId!,
                                                                  );
      },
      onClosed: onClosed,
      tappable: false,
      closedBuilder: closedBuilder,
    );
  }
}
