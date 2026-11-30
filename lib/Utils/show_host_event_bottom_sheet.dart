import 'package:flutter/material.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Screen/Add Recipe/add_recipe_screen.dart';

showHostEventBottomSheet(BuildContext context) {
  showModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        return const BottomSheet();
      });
}

class BottomSheet extends StatefulWidget {
  const BottomSheet({Key? key}) : super(key: key);

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(15), topLeft: Radius.circular(15))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
              onTap: () {
                Navigator.pop(context);
                AppUtils.instance.pushScreen(context, const AddRecipeScreen());
              },
              child: Container(
                height: size.height * 0.05,
                width: size.width * 0.4,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                        bottomRight: Radius.circular(10))),
                child: Center(
                    child: Text(
                  "Recipe",
                  style: TextStyle(
                      fontFamily: AppFont.latoRegular,
                      fontSize: size.width * 0.045,
                      fontWeight: FontWeight.w600),
                )),
              )),
          // InkWell(
          //   onTap: () {
          //     Provider.of<HomeTabController>(context, listen: false)
          //         .changeProductTab(Tabs.home, 0);
          //     AppUtils.instance
          //         .pushScreen(context, const HostEvent(), isReplace: true);
          //   },
          //   child: Padding(
          //     padding: EdgeInsets.only(top: size.height * 0.02),
          //     child: Container(
          //       height: size.height * 0.05,
          //       width: size.width * 0.4,
          //       decoration: const BoxDecoration(
          //           color: Colors.white,
          //           borderRadius: BorderRadius.only(
          //               topLeft: Radius.circular(10),
          //               topRight: Radius.circular(10),
          //               bottomRight: Radius.circular(10))),
          //       child: Center(
          //           child: Text(
          //         "Host Event",
          //         style: TextStyle(
          //             fontFamily: AppFont.latoRegular,
          //             fontSize: size.width * 0.045,
          //             fontWeight: FontWeight.w600),
          //       )),
          //     ),
          //   ),
          // ),
          // InkWell(
          //   onTap: () {
          //     Provider.of<HomeTabController>(context, listen: false)
          //         .changeProductTab(Tabs.home, 0);
          //     Navigator.pop(context);
          //     AppUtils.instance.pushScreen(context, const UploadVlogVideo());
          //     // AppUtils.instance.
          //   },
          //   child: Padding(
          //     padding: EdgeInsets.only(top: size.height * 0.02),
          //     child: Container(
          //       height: size.height * 0.05,
          //       width: size.width * 0.4,
          //       decoration: const BoxDecoration(
          //           color: Colors.white,
          //           borderRadius: BorderRadius.only(
          //               topLeft: Radius.circular(10),
          //               topRight: Radius.circular(10),
          //               bottomRight: Radius.circular(10))),
          //       child: Center(
          //           child: Text(
          //         StringConstraint.treats,
          //         style: TextStyle(
          //             fontFamily: AppFont.latoRegular,
          //             fontSize: size.width * 0.045,
          //             fontWeight: FontWeight.w600),
          //       )),
          //     ),
          //   ),
          // ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: size.height * 0.03),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.appRedColor,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: size.height * 0.02),
                  child: Icon(Icons.close,
                      color: Colors.white70, size: size.width * 0.09),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
