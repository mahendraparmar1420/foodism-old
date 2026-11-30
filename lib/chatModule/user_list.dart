import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:provider/provider.dart';
import '../Constraint/color_constraint.dart';
import '../Constraint/component_constraint.dart';
import '../Utils/bottomNavigationController.dart';
import '../Utils/custom_loader.dart';
import '../Utils/no_data_found.dart';
import 'chat_screen.dart';
import 'model/bloc/user_list_bloc.dart';
import 'model/entity/user_list_response.dart';
import 'model/state/user_list_state.dart';

class UserList extends StatefulWidget {
  const UserList( {Key? key,this.payload,}) : super(key: key);

  static const String routeName = '/secondPage';

  final String? payload;
  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  UserListBloc userListBloc = UserListBloc();
  List<userListData> userList = [];
  bool iconCheck = false;
  FocusNode myFocusNode = FocusNode();
  TextEditingController searchController = TextEditingController();
  int userListCount = 0;

  /// user list listener
  userListListener() {
    userListBloc.userListState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          userList = value.data!.data!;
        userList.removeWhere((item) => item.id.toString() == getUserId());
        } else {
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getUserData() {
    userListBloc.userListDs(search:searchController.text);
    userListListener();
  }

  Widget _listMainWidget(Size size) => StreamBuilder<UserListState>(
      stream: userListBloc.userListState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return userList.isEmpty
              ? Center(child: CustomLoader(size: size.width * 0.2))
              : ProfileMainWidget(size);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return ProfileMainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return userList.isNotEmpty
              ? CustomLoader(size: size.width * 0.2)
              : NoDataFound(size: size);
        }
        return ProfileMainWidget(size);
      });

  @override
  void initState() {
    getUserData();
    print("sender user id is ${getUserId()}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:
      AppBar(
        backgroundColor: AppColors.scaffoldBackGroundColor,
        elevation: 0.0,
        centerTitle: false,
        titleSpacing: 0.0,
        automaticallyImplyLeading: false,
        title: Container(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                          child: InkWell(
                              onTap: () {
                                AppUtils.instance.popScreen(context);
                              },
                              child: Icon(
                                Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios_outlined,
                                size: size.width * 0.08,
                                color: AppColors.primaryColor,
                              ))),
                      iconCheck == true
                          ? Expanded(
                              child: Padding(
                              padding: EdgeInsets.only(left: size.width * 0.03),
                              child: Container(
                                height: size.height * 0.06,
                                decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(20.0),
                                    color: Colors.white
                                    // border: new Border.all(
                                    //   color: Colors.black,
                                    //
                                    //   width: 1.0,
                                    // ),
                                    ),
                                child: new TextField(
                                  controller: searchController,
                                  onSubmitted: (value) {
                                    userList.clear();
                                    getUserData();
                                  },
                                  cursorColor: Colors.grey,
                                  textAlign: TextAlign.left,
                                  decoration: new InputDecoration(
                                    prefix: Text("  "),
                                    suffixIcon: InkWell(
                                      onTap: () {
                                        userList.clear();

                                        getUserData();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Icon(
                                        Icons.search,
                                        color: Colors.black,
                                      ),
                                    ),
                                    hintText: 'typing...',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ))
                          : Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.04),
                              child: Container(
                                child: Text(StringConstraint.selectContact,
                                    style: TextStyle(
                                        fontSize: size.width * 0.055,
                                        fontFamily: AppFont.latoBold,color: AppColors.appBarBlackText)),
                              ),
                            ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.03,
                          vertical: size.height * 0.02),
                      child: iconCheck == true
                          ? InkWell(
                              onTap: () {
                                setState(() {
                                  searchController.text = "";
                                  userList.clear();
                                  getUserData();
                                  iconCheck = false;
                                });
                              },
                              child: Container(
                                child: Icon(
                                  Icons.close,
                                  size: size.width * 0.065,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            )
                          : InkWell(
                              onTap: () {
                                setState(() {
                                  iconCheck = true;
                                  userList.clear();
                                  getUserData();
                                });
                              },
                              child: Container(
                                child: Icon(
                                  Icons.search,
                                  size: size.width * 0.065,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: _listMainWidget(size),
    );
  }

  /// Main Widget
  ProfileMainWidget(Size size) {
    return userList.isEmpty
        ? Center(
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    ImageConstraint.noEvent,
                    width: size.width * 0.35,
                  ),
                  Text(
                    StringConstraint.noProfileAvailable,
                    style: ComponentConstraint.noDataFoundStyle(size),
                  )
                ],
              ),
            ),
          )
        : Container(
            color: Colors.white,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    child: ListView.separated(
                      itemCount: userList.length, //recipeListMain.length,
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return

                          Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.02,
                              vertical: size.height * 0.015),
                          child: InkWell(
                            onTap: () {
                              if(userList[index].newchat!.isNotEmpty) {
                                for (int i = 0;
                                i < userList[index].newchat!.length;
                                i++) {
                                  if (getUserId() ==
                                      userList[index].newchat![i].senderId
                                          .toString() || getUserId() ==
                                      userList[index].newchat![i].receiverId
                                          .toString()) {
                                    print("if");
                                    var a = userList[index].newchat![i].chatId
                                        .toString();
                                    AppUtils.instance.pushScreen(context,
                                        ChatScreen(
                                          userName: userList[index].name
                                              .toString(),
                                          chatId: a,
                                          receiverId: userList[index].id
                                              .toString(),));
                                  }
                                  else {
                                    if (getUserId() !=
                                        userList[index].newchat![i].senderId
                                            .toString() || getUserId() !=
                                        userList[index].newchat![i].receiverId
                                            .toString()) {
                                      print("else if");
                                      AppUtils.instance.pushScreen(context,
                                          ChatScreen(
                                            userName: userList[index].name
                                                .toString(),
                                            chatId: "null",
                                            receiverId: userList[index].id
                                                .toString(),));
                                    }
                                  }
                                }
                              }
                              else {
                                print("else");
                                AppUtils.instance.pushScreen(context,
                                    ChatScreen(
                                      userName: userList[index].name.toString(),
                                      chatId: "null",
                                      receiverId: userList[index].id
                                          .toString()));
                              }
                            },
                            child: Container(
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(200),
                                        child: CircleAvatar(
                                          child: Container(
                                            color: AppColors.lightGrey,
                                            height: size.height,
                                            width: size.width,
                                            child: Image.network(
                                                userList[index]
                                                    .userimage
                                                    .toString(),
                                                errorBuilder: (context, url,
                                                        error) =>
                                                    Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal:
                                                                  size.width *
                                                                      0.0),
                                                      child: Image.asset(
                                                        ImageConstraint.prPic,
                                                        height:
                                                            size.height,
                                                        width: size.width,
                                                      ),
                                                    ),
                                                fit: BoxFit.cover),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: size.width * 0.03),
                                    Container(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(userList[index].name.toString(),
                                              style: TextStyle(
                                                  fontFamily: AppFont.latoBold,
                                                  fontSize: size.width * 0.045,
                                                  color: AppColors
                                                      .textFontColor1)),

                                          Text(
                                              userList[index]
                                                  .handler
                                                  .toString() == "null"? "" :  userList[index]
                                                  .handler
                                                  .toString(),
                                              style: TextStyle(
                                                  fontFamily:
                                                      AppFont.latoRegular,
                                                  fontSize: size.width * 0.04,
                                                  color: AppColors.fontColor)),
                                        ],
                                      ),
                                    ),
                                  ]),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox.shrink();
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
