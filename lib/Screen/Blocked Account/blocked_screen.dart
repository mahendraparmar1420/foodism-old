import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Blocked%20Account/bloc/blocked_account_bloc.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/blocked_account_response.dart';
import 'package:foodism/Screen/Blocked%20Account/state/blocked_account_state.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/no_data_found.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Loading/constants.dart';
import '../../Loading/newsCardSkelton.dart';
import '../../Utils/animationBottomController.dart';
import '../../Utils/app_utils.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/follow_button.dart';
import '../../Utils/no_data_found.dart';
import '../../Utils/showImage.dart';
import '../../Utils/show_host_event_bottom_sheet.dart';
import '../../Utils/tab_controller.dart';
import '../../internet_checker.dart';
import '../../main.dart';
import '../Following Page/model/entity/following_model.dart';
import 'bloc/bloc_user_bloc.dart';
import 'entity/block_user_request.dart';
import 'entity/block_user_response.dart';

class BlockedScreen extends StatefulWidget {
  const BlockedScreen({Key? key}) : super(key: key);

  @override
  State<BlockedScreen> createState() => _BlockedScreenState();
}

class _BlockedScreenState extends State<BlockedScreen> {
  List<Following> followList = [];

  List<BlockedAccountData> blockedList = [];
  BlockedAccountBloc blockedAccountBloc = BlockedAccountBloc();

  /// Block User
  BlockUserBloc blockUserBloc = BlockUserBloc();
  BlockUserRequest blockUserRequest = BlockUserRequest();
  BlockUserResponse blockUserResponse = BlockUserResponse();

  @override
  void initState() {
    super.initState();
    // dataAdd();
    getDataAll();
  }

  getDataAll() async {
    if (await statusChecker() == InternetConnectionStatus.connected) {
      blockedAccountBloc.blockAccount();
      listenForBlockedAccount();
    } else {
      noInternetNavigator(context);
    }
  }

  blockUserListener(int int) {
    blockUserBloc.blockUserState.listen((value) async {
      if (value.isCompleted()) {
        blockedList.removeAt(int);
        if (mounted) {
          setState(() {});
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  listenForBlockedAccount() {
    blockedAccountBloc.blockAccountState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          blockedList = value.data!.data!;

          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.errors![0].message ==
              APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:buildAppBar(name: StringConstraint.blockedAccounts, context: context, size: size,backGroundColor: AppColors.scaffoldBackGroundColor,textColor: AppColors.appBarBlackText),
      // appBar: AppBarShow.appBarShow(color: Colors.white),
      body: _widgetMain(size),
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

  Widget _widgetMain(Size size) => StreamBuilder<BlockedAccountState>(
      stream: blockedAccountBloc.blockAccountState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return ListView.separated(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) => const NewsCardSkelton(),
            separatorBuilder: (context, index) =>
            const SizedBox(height: defaultPadding),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return WidgetMain(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return NoDataFoundColumn(text: StringConstraint.noBlockedUsers);
        }
        return WidgetMain(size);
      });

  Widget WidgetMain(Size size) {
    return blockedList.isEmpty
        ? Container(
            width: size.width,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15)),
                color: Colors.white),
            child:
            Center(child: NoDataFoundColumn(text: StringConstraint.noBlockedUsers)))
        : Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15)),
          color: Colors.white),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
        child: ListView.builder(
            shrinkWrap: true,
            physics: BouncingScrollPhysics(),
            itemCount: blockedList.length,
            itemBuilder: (context, index) {
              return SizedBox(
                width: size.width,
                height: size.height * 0.11,
                child: LayoutBuilder(builder: (context, constraint) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: constraint.maxHeight * 0.9,
                        width: constraint.maxWidth,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: constraint.maxHeight * 0.1),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                    height: constraint.maxHeight * 1,
                                    child: ShowImageProfile(
                                      blockedList[index]
                                          .userimage
                                          .toString(),
                                    )),
                              ),
                              Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 5.0),
                                    child: Text(
                                      blockedList[index].name.toString() == "null" ? "" : blockedList[index].name.toString(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontFamily: AppFont.latoRegular,
                                          fontWeight: FontWeight.w600,
                                          fontSize:
                                          constraint.maxWidth * 0.045),
                                    ),
                                  )),
                              Padding(
                                padding: EdgeInsets.only(
                                    right: constraint.maxWidth * 0.008,
                                    bottom: constraint.maxHeight * 0.04,
                                    top: constraint.maxHeight * 0.04),
                                child: FollowButton(
                                    onTap: () {
                                      blockUserRequest.userId =
                                          blockedList[index]
                                              .userId
                                              .toString();
                                      blockUserRequest.type = "unblock";
                                      blockUserBloc.blockUserDs(
                                          blockUserRequest:
                                          blockUserRequest);
                                      blockUserListener(index);
                                    },
                                    text: StringConstraint.unblock),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: constraint.maxHeight * 0.015,
                        color: Colors.black26,
                      )
                    ],
                  );
                }),
              );
            }),
      ),
    );
  }
}
