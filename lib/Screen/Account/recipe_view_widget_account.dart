import 'package:flutter/material.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/app_utils.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Recipes/model/bloc/delete_recipe_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_list_response.dart';

class AccountViewRecipeWidget extends StatefulWidget {
  final RecipeList recipeList;
  final VoidCallback openContainer;
  final onTap;
  final String whichPlace;


  const AccountViewRecipeWidget({Key? key,required this.recipeList,
    required this.openContainer,
    this.onTap,
    required this.whichPlace

  }) : super(key: key);

  @override
  State<AccountViewRecipeWidget> createState() => _AccountViewRecipeWidgetState();
}

class _AccountViewRecipeWidgetState extends State<AccountViewRecipeWidget> {

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return InkWellOverlay(
        openContainer: widget.openContainer,
        child:

      Stack(children: [
      Container(
        decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius:
            BorderRadius.all(Radius.circular(10))),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
              height: size.height * 0.15,
              width: size.width,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10)),
                child: ViewImage(
                  url:
                  '${widget.recipeList.coverPhoto}',
                ),
              )),
          Flexible(
            child: Container(
              //  color: Colors.yellow,
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment:
                CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: size.width * 0.01),
                      child: Container(
                        //  color: Colors.red,
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.recipeList
                                  .name
                                  .toString(),
                              overflow:
                              TextOverflow.ellipsis,
                              maxLines: 1,
                              style: ProfileConstraint
                                  .profileRecipeNameTextStyle(
                                  size),
                            ),
                            // Row(
                            //   children: [
                            //     Text(
                            //       "4.3",
                            //       maxLines: 1,
                            //       style: TextStyle(
                            //           color: AppColors
                            //               .primaryColor,
                            //           fontFamily:
                            //           AppFont.cooperMdBT,
                            //           fontSize:
                            //           size.width * 0.035),
                            //     ),
                            //     Icon(
                            //       Icons.star,
                            //       size: size.width * 0.04,
                            //       color:
                            //       AppColors.primaryColor,
                            //     )
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: size.width * 0.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                          Radius.circular(10)),
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      crossAxisAlignment:
                      CrossAxisAlignment.center,
                      children: [
                        // Icon(
                        //   Icons.lock_open,
                        //   color: AppColors.primaryColor,
                        //   size: size.width * 0.05,
                        // ),

                        // InkWell(
                        //   onTap: () {
                        //     // AppUtils.instance.pushScreen(context, UpdateRecipe(  type:
                        //     // recipeListMain[index].recipeType.toString(),
                        //     //   recipeId: recipeListMain[index].id.toString(),
                        //     //   recipeName:
                        //     //   recipeListMain[index].name.toString(),));
                        //   },
                        //   child: Icon(
                        //     Icons.edit,
                        //     color: Colors.black,
                        //     size: size.width * 0.05,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),

      ///Video Icon If Recipe is Video
      widget.recipeList.recipeType != "Written"
          ? IgnorePointer(
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                  Radius.circular(10)),
            ),
            height: size.height * 0.15,
            width: size.width,
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.005,
                    horizontal: size.width * 0.01),
                child: Image.asset(
                  ImageConstraint.videoIcon,
                  width: size.height * 0.05,
                  color: Colors.white,
                ),
              ),
            )),
      )
          : Container(),

      ///Delete Icon
      widget.whichPlace != "Me" ? SizedBox.shrink() : Container(
        decoration: BoxDecoration(
            borderRadius:
            BorderRadius.all(Radius.circular(10)),
            gradient: LinearGradient(
              stops: [0.8, 0.9],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black26],
            )),
        height: size.height * 0.15,
        width: size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: widget.onTap,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.02,
                        vertical: size.height * 0.005),
                    child: Image.asset(
                      ImageConstraint.deleteIcon,
                      //  color: Colors.white,
                      width: size.width * 0.05,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ]));
  }



}
