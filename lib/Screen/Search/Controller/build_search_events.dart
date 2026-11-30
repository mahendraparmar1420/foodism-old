import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Screen/Search/Controller/search_inkwell.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../Home_screen/Events/model/entity/event_list_response.dart';
import '../../Home_screen/Events/particular_event_view.dart';
import '../../Home_screen/Helper/inkwell.dart';

class BuildSearchEvents extends StatelessWidget {
  const BuildSearchEvents(
      {Key? key,
        required this.size,
        required this.eventSearch,
        required this.openContainer,

      })
      : super(key: key);

  final Size size;
  final EventDataList eventSearch;
  final VoidCallback openContainer;

  @override
  Widget build(BuildContext context) {

    return SearchInkWellOverlay(
        openContainer:openContainer,
        child:
      SizedBox(
        height: size.height * 0.15,
        width: size.width,
        child: LayoutBuilder(builder: (context, constraint) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                          width: constraint
                              .maxWidth * 0.35,
                          height: constraint
                              .maxHeight * 0.7,
                          child: ViewImage(url: eventSearch.images![0].toString(),)
                      )),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: constraint.maxWidth * 0.02),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
          capitalizeAllSentence(eventSearch.name.toString()),
                            maxLines: 2,
                            style: ProfileConstraint.profileRecipeNameTextStyle(size),
                          ),
                          Text(
                              "Participant:${eventSearch.participant!.length}",
                              style: TextStyle(
                                  fontFamily: AppFont.latoRegular,
                                  color: Colors.black54,
                                  fontSize:
                                  constraint.maxWidth * 0.04)),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              Container(
                height: 1,
                color: Colors.black54,
              ),
            ],
          );
        }),
      ) );
  }
}
