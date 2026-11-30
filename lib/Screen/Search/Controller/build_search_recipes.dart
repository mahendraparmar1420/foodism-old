import 'package:flutter/material.dart';
import 'package:foodism/Screen/Home_screen/Events/upcoming_events_view.dart';
import 'package:foodism/Screen/Search/Controller/search_inkwell.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/time_zone_get.dart';

import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../Home_screen/Helper/recipe_view_detailed.dart';
import '../../Home_screen/Recipes/model/entity/recipe_list_response.dart';
import '../model/searchmodel.dart';

class BuildSearchRecipes extends StatelessWidget {
  const BuildSearchRecipes({
    Key? key,
    required this.size,
    required this.recipeList,
    required this.openContainer,
  }) : super(key: key);

  final Size size;
  final RecipeList recipeList;
  final VoidCallback openContainer;


  @override
  Widget build(BuildContext context) {
    return SearchInkWellOverlay(
        openContainer:openContainer,
        child:

      SizedBox(
      height: size.height * 0.14,
      width: size.width,
      child: LayoutBuilder(
          builder: (context, constraint) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  crossAxisAlignment:
                  CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment
                      .center,
                  children: [
                    ClipRRect(
                        borderRadius:
                        BorderRadius.circular(10),
                        child: Container(
                            width: constraint
                                .maxWidth * 0.35,
                            height: constraint
                                .maxHeight * 0.7,
                            child: ViewImage(url: recipeList.coverPhoto.toString(),)
                        )),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets
                            .symmetric(
                            horizontal: constraint
                                .maxWidth * 0.02),
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment
                              .start,
                          children: [
                            Text(
            capitalizeAllSentence(recipeList.name.toString()),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ProfileConstraint.profileRecipeNameTextStyle(size),
                            ),
                            Text("${recipeList.cookingTime.toString()} min",
                                style: TextStyle(
                                    fontFamily: AppFont
                                        .latoSemiBold,
                                    color: Colors.black54,
                                    fontSize:
                                    constraint
                                        .maxWidth *
                                        0.04)),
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
      ));
  }
}
