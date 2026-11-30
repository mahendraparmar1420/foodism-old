import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:foodism/Utils/tab_controller.dart';
import 'package:provider/provider.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/get_user_data.dart';
import '../Screen/Burger Menu/burger_menu_screen.dart';
import '../Screen/Main Display/main_home.dart';
import 'app_utils.dart';
import 'loginOrSignup.dart';

class AnimatedBottomNavigation extends StatelessWidget {
const AnimatedBottomNavigation({
Key? key,
required this.iconList,
}) : super(key: key);

final List<IconData> iconList;


@override
Widget build(BuildContext context) {
  Size size = MediaQuery.of(context).size;
  return AnimatedBottomNavigationBar(
      backgroundColor: const Color(0xFF212121),
      activeColor: AppColors.appRedColor,
      inactiveColor: const Color(0xFF7a705b),
      leftCornerRadius: 20,
      blurEffect: false,
      iconSize: MediaQuery.of(context).size.width * 0.08,
      rightCornerRadius: 20,
      icons: iconList,
      notchMargin: 5,
      activeIndex: Provider.of<HomeTabController>(context, listen: true)
          .bottomNavIndex,
      gapLocation: GapLocation.center,
      notchSmoothness: NotchSmoothness.sharpEdge,
      onTap: (index) => index == 3 && getUserToken() == "" ? loginOrSignupBottomSheet(context) :
      Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(
              index == 0
                  ? {
                Provider.of<HomeTabController>(context, listen: false)
                    .changeProductTab(Tabs.home,0),
                AppUtils.instance
                    .pushScreen(context, MainHomeScreen(), isRemoveUntil: true),
              }
                  : index == 1
                  ? {
                Provider.of<HomeTabController>(context, listen: false)
                    .changeProductTab(Tabs.search,1),
                AppUtils.instance
                    .pushScreen(context, MainHomeScreen(), isRemoveUntil: true),
              }
                  :

              index == 2
                  ? {
                Provider.of<HomeTabController>(context, listen: false)
                    .changeProductTab(Tabs.burgerMenu,2),
                AppUtils.instance
                    .pushScreen(context, MainHomeScreen(), isRemoveUntil: true),
              } :
              {
                Provider.of<HomeTabController>(context, listen: false)
                    .changeProductTab(Tabs.account,3),
                AppUtils.instance
                    .pushScreen(context, MainHomeScreen(), isRemoveUntil: true),
              },
              index)
    //other params
  );
}
}