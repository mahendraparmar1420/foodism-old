import 'package:flutter/material.dart';

import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/animationBottomController.dart';
import '../../../Utils/appbar_global.dart';
import '../../../Utils/show_host_event_bottom_sheet.dart';
import '../Events/upcoming_events_view.dart';


class ViewRecipeImage extends StatelessWidget {


  const ViewRecipeImage({Key? key,required this.name,required this.image}) : super(key: key);

  final String name;
  final String image;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarShow.appBarShow(color: Colors.white),
      backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Column(
        children: [
          AppBarGlobal(size: size, appBarText: name),

          Expanded(
            child: Container(
              decoration: ComponentConstraint.whiteDecoration,
              child:   Padding(
                padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.025),
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      width: size.width * 0.95,
                      // height: size.height * 0.4,
                      child: ViewImage(
                        url:image,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            showHostEventBottomSheet(context);
          },
          backgroundColor: AppColors.appRedColor,
          child: const Icon(Icons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
      AnimatedBottomNavigation(iconList: StringListConstraint.iconList),
    );
  }
}
