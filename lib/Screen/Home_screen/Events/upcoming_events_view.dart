import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_networkimage_2/provider.dart';
import 'package:flutter_advanced_networkimage_2/transition.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Screen/Home_screen/Events/model/bloc/bookmark_add_event_bloc.dart';
import 'package:foodism/Screen/Home_screen/Events/model/bloc/bookmark_remove_event_bloc.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_add_event_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_response.dart';
import 'package:foodism/Screen/Home_screen/Events/particular_event_view.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_event_widget.dart';
import 'package:foodism/Utils/button_ui.dart';

import '../../../Constraint/api_message_string_constants.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/image_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/confirmationForParticipate.dart';
import '../../../Utils/convertIntoDate.dart';
import '../../../Utils/loginOrSignup.dart';
import '../../../Utils/showImage.dart';
import '../../Login/login_screen.dart';
import '../../Profile View/user_profile_view.dart';
import '../../Share this recipe/share_this_recipe.dart';
import '../Helper/open_container.dart';
import '../Helper/showProfileWidget.dart';
import '../Recipes/model/entity/recipe_bookmark.dart';

class UpcomingEventsView extends StatefulWidget {
  const UpcomingEventsView(
      {Key? key,
      required this.size,
      required this.showUpcoming,
      required this.eventDataList})
      : super(key: key);
  final Size size;
  final EventDataList eventDataList;
  final bool showUpcoming;

  @override
  State<UpcomingEventsView> createState() => _UpcomingEventsViewState();
}

class _UpcomingEventsViewState extends State<UpcomingEventsView> {
  int? blockUser, reportUser;
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return OpenContainerWrapper(
      path: "Events",
      transitionType: _transitionType,
      slug: widget.eventDataList.slug.toString(),
      eventTitle: widget.eventDataList.name.toString(),
      closedBuilder: (BuildContext _, VoidCallback openContainer) {
        return UpcomingEventWidget(
          size: size,
          openContainer: openContainer,
          eventDataList: widget.eventDataList,
        );
      },
      onClosed: _showMarkedAsDoneSnackbar,
    );
  }
}

class ViewImage extends StatelessWidget {
  const ViewImage({
    Key? key,
    required this.url,
  }) : super(key: key);

  final String url;

  @override
  Widget build(BuildContext context) {
    return // Reload feature included
        // Image.network('https://cdn-icons-png.flaticon.com/512/8021/8021904.png');
        //   TransitionToImage(
        //     image: AdvancedNetworkImage("${StringConstraint.s3ImageURL}/${url[0] == "/" ? url.substring(1, url.length) : url}",
        //       loadedCallback: () {
        //         print('It works!');
        //       },
        //       loadFailedCallback: () {
        //         print('Oh, no!');
        //       },
        //     ),
        //     loadingWidgetBuilder: (_, double progress, __) => Center(child: CircularProgressIndicator(value: progress,color: AppColors.primaryColor,)),
        //     fit: BoxFit.cover,
        //     placeholder: Icon(Icons.error_outline_outlined,color: AppColors.primaryColor,),
        //     enableRefresh: true,
        //   );

        // Image.network(
        //   '${StringConstraint.s3ImageURL}/${url[0] == "/" ? url.substring(1, url.length) : url}',
        //   fit: BoxFit.cover,
        //   loadingBuilder: (BuildContext context, Widget child,
        //       ImageChunkEvent? loadingProgress) {
        //     if (loadingProgress == null) {
        //       return child;
        //     }
        //     /// If Data Loading then Showing this
        //     return Center(child: CircularProgressIndicator(color: AppColors.primaryColor,));
        //   },
        //   /// If Image Network URL Not Found then Show this
        //   errorBuilder:  (context, url, error) => new Icon(Icons.error_outline_outlined,color: AppColors.primaryColor,),
        //
        // );

        CachedNetworkImage(
            imageUrl:
                "${StringConstraint.s3ImageURL}/${url[0] == "/" ? url.substring(1, url.length) : url}",
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                Image.asset(ImageConstraint.defaultGlobal, fit: BoxFit.cover),
            errorWidget: (context, url, error) {
              try {
                return Image.asset(ImageConstraint.defaultGlobal,
                    fit: BoxFit.cover);
              }
              catch(e){
                return Image.asset(ImageConstraint.defaultGlobal,
                    fit: BoxFit.cover);
              }
            });

    // TransitionToImage(
    //   image: AdvancedNetworkImage("${StringConstraint.s3ImageURL}/${url[0] == "/" ? url.substring(1, url.length) : url}",
    //     loadedCallback: () {
    //       print('It works!');
    //     },
    //     loadFailedCallback: () {
    //       print('Oh, no!');
    //     },
    //     // loadingProgress: (double progress)? {
    //     //   print('Now Loading: $progress');
    //     // },
    //   ),
    //   loadingWidgetBuilder: (_, double progress, __) => Text(progress.toString()),
    //   fit: BoxFit.contain,
    //   placeholder: const Icon(Icons.refresh),
    //   width: 400.0,
    //   height: 300.0,
    //   enableRefresh: true,
    // );
  }
}
