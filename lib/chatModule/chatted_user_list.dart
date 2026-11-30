import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/chatModule/model/bloc/delete_chatted_user_bloc.dart';
import 'package:foodism/chatModule/user_list.dart';
import 'package:intl/intl.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';
import '../Constraint/color_constraint.dart';
import '../Constraint/component_constraint.dart';
import '../Screen/Main Display/main_home.dart';
import '../Utils/bottomNavigationController.dart';
import '../Utils/custom_loader.dart';
import '../Utils/no_data_found.dart';
import 'DatabaseHelper/encrypt_decrypt.dart';
import 'chat_screen.dart';
import 'model/bloc/chattedlist_bloc.dart';
import 'model/entity/chattedlist_response.dart';
import 'model/state/chattedlist_state.dart';
import 'package:encrypt/encrypt.dart' as encrypt;


class ChattedUserList extends StatefulWidget {

  static const id = "chat_screen";
  const ChattedUserList({Key? key}) : super(key: key);

  @override
  State<ChattedUserList> createState() => _ChattedUserListState();
}

class _ChattedUserListState extends State<ChattedUserList> {
  ProgressDialog? pd;
  chattedUserListBloc chattedListUserBloc = chattedUserListBloc();
  DeleteChattedUserBloc deleteChattedUserBloc = DeleteChattedUserBloc();
  List<chattedListData> chattedList = [];
  bool iconCheck = false;
  FocusNode myFocusNode = FocusNode();
  TextEditingController searchController = TextEditingController();

  /// chatted user list listener
  chattedUserListListener() {
    chattedListUserBloc.chattedUserListState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          // recipeListMain.clear();
          chattedList = value.data!.data!;
          setState(() {});
        } else {
          // StringConstraint.noDataFound.showToast(context);
          //  APIMessageStringConstants.rowNotFound.showToast(context);
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// Chatted User Delete listener
  deleteChattedUserListener() {
    deleteChattedUserBloc.deleteUserState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.message!.isNotEmpty) {
          // recipeListMain.clear();
         // chattedList = value.data!.data!;
          setState(() {});
        } else {
          // StringConstraint.noDataFound.showToast(context);
          //  APIMessageStringConstants.rowNotFound.showToast(context);
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    print("get user name is ${getUserId()}");
    getData();
    super.initState();
  }

  getData() {
    chattedListUserBloc.chattedListDs();
    chattedUserListListener();
  }

  /// stream widget
  Widget _chattedUserListWidget(Size size) =>
      StreamBuilder<ChattedUserListState>(
          stream: chattedListUserBloc.chattedUserListState,
          builder: (context, snapshot) {
            if (snapshot.data?.isLoading() ?? false) {
              return chattedList.isEmpty
                  ? Center(child: CustomLoader(size: size.width * 0.2))
                  : NoDataFound(size: size);
            }
            if (snapshot.data?.isCompleted() ?? false) {
              return mainWidget(size, context);
            }
            if (snapshot.data?.isError() ?? false) {
              return chattedList.isNotEmpty
                  ? CustomLoader(size: size.width * 0.2)
                  : mainWidget(size, context);
            }
            return mainWidget(size, context);
          });

  @override
  Widget build(BuildContext context) {
    pd = ProgressDialog(context: context);

    Size size = MediaQuery.of(context).size;
    return WillPopScope(
        onWillPop: () async {
          Navigator.of(context).pushAndRemoveUntil(
              PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: const MainHomeScreen()), (context) {
            return false;
          });
          return false;
        },
        child: Scaffold(
          // appBar: AppBar(
          //   backgroundColor: AppColors.textFontColor2,
          //   titleSpacing: 0.0,
          //   automaticallyImplyLeading: false,
          //   centerTitle: false,
          //   title: Container(
          //     child: Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Expanded(
          //             child: Row(
          //               children: [
          //                 Container(
          //                     child: InkWell(
          //                         onTap: () {
          //                           Navigator.of(context).pushAndRemoveUntil(
          //                               PageTransition(
          //                                   type:
          //                                       PageTransitionType.leftToRight,
          //                                   child: MainHomeScreen()),
          //                               (context) {
          //                             return false;
          //                           });
          //                           // AppUtils.instance.popScreen(context);
          //                         },
          //                         child: Icon(
          //                           Icons.arrow_back,
          //                           size: size.width * 0.07,
          //                         ))),
          //
          //                 Padding(
          //                   padding: EdgeInsets.symmetric(
          //                       horizontal: size.width * 0.04),
          //                   child: Container(
          //                     child: Text(StringConstraint.foodism,
          //                         style:
          //                             TextStyle(fontFamily: AppFont.latoBold)),
          //                   ),
          //                 ),
          //                 // iconCheck == true
          //                 //     ? Expanded(
          //                 //         child: Padding(
          //                 //         padding: EdgeInsets.only(left: size.width * 0.03),
          //                 //         child: Container(
          //                 //           height: size.height * 0.04,
          //                 //           decoration: BoxDecoration(
          //                 //               shape: BoxShape.rectangle,
          //                 //               borderRadius: BorderRadius.circular(20.0),
          //                 //               color: Colors.white
          //                 //               // border: new Border.all(
          //                 //               //   color: Colors.black,
          //                 //               //
          //                 //               //   width: 1.0,
          //                 //               // ),
          //                 //               ),
          //                 //           child: new TextFormField(
          //                 //             cursorColor: Colors.grey,
          //                 //             textAlign: TextAlign.left,
          //                 //             decoration: new InputDecoration(
          //                 //               prefix: Text("  "),
          //                 //               suffixIcon: Icon(
          //                 //                 Icons.search,
          //                 //                 color: Colors.black,
          //                 //               ),
          //                 //               hintText: 'typing...',
          //                 //               border: InputBorder.none,
          //                 //             ),
          //                 //           ),
          //                 //         ),
          //                 //       ))
          //                 //     : Padding(
          //                 //         padding: EdgeInsets.symmetric(
          //                 //             horizontal: size.width * 0.04),
          //                 //         child: Container(
          //                 //           child: Text(StringConstraint.foodism,
          //                 //               style: TextStyle(
          //                 //                   fontFamily: AppFont.latoBold)),
          //                 //         ),
          //                 //       ),
          //               ],
          //             ),
          //           ),
          //           // Row(
          //           //   children: [
          //           //     Padding(
          //           //       padding: EdgeInsets.symmetric(
          //           //           horizontal: size.width * 0.03,
          //           //           vertical: size.height * 0.02),
          //           //       child: iconCheck == true
          //           //           ? InkWell(
          //           //               onTap: () {
          //           //                 setState(() {
          //           //                   iconCheck = false;
          //           //                 });
          //           //               },
          //           //               child: Container(
          //           //                 child: Icon(
          //           //                   Icons.close,
          //           //                   size: size.width * 0.065,
          //           //                 ),
          //           //               ),
          //           //             )
          //           //           : InkWell(
          //           //               onTap: () {
          //           //                 setState(() {
          //           //                   iconCheck = true;
          //           //                 });
          //           //               },
          //           //               child: Container(
          //           //                 child: Icon(
          //           //                   Icons.search,
          //           //                   size: size.width * 0.065,
          //           //                 ),
          //           //               ),
          //           //             ),
          //           //     ),
          //           //   ],
          //           // ),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
          appBar: AppBar(
            backgroundColor: AppColors.scaffoldBackGroundColor,
            elevation: 0.0,
            centerTitle: false,
            titleSpacing: 0.0,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                InkWell(
                  onTap: (){
                    Provider.of<BottomNavigationController>(context, listen: false)
                        .changeController(false);
                    Navigator.of(context).pushAndRemoveUntil(
                        PageTransition(
                            type:
                            PageTransitionType.leftToRight,
                            child: const MainHomeScreen()),
                            (context) {
                          return false;
                        });
                  },
                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: size.width * 0.01),
                    child: Icon(
                      Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios_outlined,
                      size: size.width * 0.08,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                Text(
                  capitalizeAllSentence("Direct Message"),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppFont.latoRegular,letterSpacing: 0.5,
                    fontSize: size.width * 0.055,
                    color: AppColors.appBarBlackText,
                    fontWeight: FontWeight.w600,),
                ),
              ],
            ),
          ),

          body: _chattedUserListWidget(size),
        ));
  }

  /// Main Widget
  mainWidget(Size size, BuildContext context) {
    ProgressDialog pd = ProgressDialog(context: context);

    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          Column(
            children: [
              chattedList.isEmpty
                  ? Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.09),
                            child: Text(
                              StringConstraint.chatEmpty,
                              style: TextStyle(
                              fontSize: size.width * 0.05,
                              fontFamily: AppFont.latoSemiBold),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Expanded(
                      child: Container(
                        child: ListView.separated(
                          itemCount:
                              chattedList.length, //recipeListMain.length,
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            List date = [];
                            dynamic createdAtDate;
                            dynamic text;
                            var createdAt = DateTime.parse(
                                chattedList[index].updatedAt.toString());
                            text =
                                "${createdAt.day}-${createdAt.month}-${createdAt.year}";
                            createdAtDate = DateTime(
                                int.parse(createdAt.year.toString()),
                                int.parse(createdAt.month.toString()),
                                int.parse(createdAt.day.toString()),
                                int.parse(createdAt.hour.toString()),
                                int.parse(createdAt.minute.toString()),
                                int.parse(createdAt.second.toString()));
                            if (date.every((element) => element != text)) {
                              date.add(text);
                            }

                            bool is24HoursFormat =
                                MediaQuery.of(context).alwaysUse24HourFormat;
                            dynamic to12hours;
                            dynamic to24hours;
                            if (is24HoursFormat) {
                              var utc = createdAt.toUtc().toLocal();
                              to24hours = DateFormat('H:mm').format(utc);
                            } else {
                              var utc = createdAt.toUtc().toLocal();
                              to12hours = DateFormat('h:mm a').format(utc);
                            }

                            var a = is24HoursFormat ? to24hours : to12hours;

                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.03,
                                  vertical: size.height * 0.008),
                              child: InkWell(
                                onLongPress: (){
                                  Future.delayed(
                                      const Duration(seconds: 0),
                                          () => showDialog<void>(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Text(
                                                StringConstraint.deleteThisChat,
                                                style: DirectMessageConstraint
                                                    .directMessageTopText(size)),
                                            content: Text(
                                                StringConstraint
                                                    .areYouSureDeleteMessage,
                                                style: DirectMessageConstraint
                                                    .directMessageMiddleText(
                                                    size)),
                                            actions: <Widget>[
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.end,
                                                children: [
                                                  ///Cancel Button
                                                  InkWell(
                                                    onTap: () {
                                                      Navigator.pop(
                                                          context, false);
                                                      // AppUtils.instance.popScreen(context);
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .textFontColor2),
                                                          borderRadius:
                                                          const BorderRadius.all(
                                                              Radius.circular(
                                                                  10))),
                                                      //  height: size.height * 0.1,
                                                      //  width: size.width * 0.27,
                                                      child: Center(
                                                        child: Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                              horizontal:
                                                              size.width *
                                                                  0.03,
                                                              vertical:
                                                              size.height *
                                                                  0.01),
                                                          child: Text(
                                                            StringConstraint
                                                                .cancelButton,
                                                            style: PopUpBottomSheet
                                                                .popUpButtonText(
                                                                size: size,
                                                                color: AppColors
                                                                    .textFontColor2),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                  ///Delete Chat Button
                                                  InkWell(
                                                    onTap: ()  {
                                                      setState(() {});
                                                      // pd.show(
                                                      //   max: 10,
                                                      //   msg: "please Wait",
                                                      //   borderRadius: 10,
                                                      //   valuePosition: ValuePosition.center,
                                                      //   progressBgColor: AppColors.appRedColor,
                                                      //
                                                      //   progressValueColor: AppColors.scaffoldBackGroundColor,
                                                      // );
                                                      deleteChattedUserBloc.deleteChattedUserDs(chatId:chattedList[index]
                                                          .chatId
                                                          .toString() );
                                                     // pd.close();
                                                      chattedList.removeAt(index);
                                                      // await FirebaseFirestore
                                                      //     .instance
                                                      //     .collection("chats")
                                                      //     .doc(widget.chatId)
                                                      //     .collection("messages")
                                                      //     .get()
                                                      //     .then((querySnapshot) {
                                                      //   for (var doc
                                                      //   in querySnapshot
                                                      //       .docs) {
                                                      //     DatabaseHelper
                                                      //         .changeMessageStatus(
                                                      //         roomId: widget
                                                      //             .chatId,
                                                      //         fieldName:
                                                      //         loggedUserId,
                                                      //         value: 'true',
                                                      //         dataId: doc.id);
                                                      //
                                                      //     // deleteMessage(
                                                      //     //     roomId: widget
                                                      //     //         .chatId,
                                                      //     //     dataId: doc.id);
                                                      //
                                                      //     // try {
                                                      //     //   DatabaseHelper
                                                      //     //       .LastMsgApiCall(
                                                      //     //       roomId: widget
                                                      //     //           .chatId,
                                                      //     //       text: "",
                                                      //     //       recId: widget
                                                      //     //           .receiverId,
                                                      //     //       messageType:
                                                      //     //       "text");
                                                      //     // } catch (e) {
                                                      //     //   debugPrint(
                                                      //     //       e.toString());
                                                      //     // }
                                                      //   }
                                                      // });
                                                      AppUtils.instance
                                                          .popScreen(context);
                                                      AppUtils.instance
                                                          .popScreen(context);
                                                      //  AppUtils.instance.pushScreen(context, LoginScreen());
                                                    },
                                                    child: Padding(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                          size.width * 0.04),
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            color: AppColors
                                                                .textFontColor2,
                                                            borderRadius:
                                                            const BorderRadius.all(
                                                                Radius
                                                                    .circular(
                                                                    10))),
                                                        // height: size.height * 0.1,
                                                        // width: size.width * 0.27,
                                                        child: Center(
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                horizontal:
                                                                size.width *
                                                                    0.03,
                                                                vertical:
                                                                size.height *
                                                                    0.01),
                                                            child: Text(
                                                              StringConstraint
                                                                  .deleteChatButton,
                                                              style: PopUpBottomSheet
                                                                  .popUpButtonText(
                                                                  size: size,
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          );
                                        },
                                      ));
                                },
                                onTap: () {
                                  AppUtils.instance.pushScreen(
                                      context,
                                      ChatScreen(
                                        userName: getUserId() ==
                                                chattedList[index]
                                                    .userId
                                                    .toString()
                                            ? chattedList[index]
                                                .rName
                                                .toString()
                                            : chattedList[index]
                                                .sName
                                                .toString(),
                                        chatId: chattedList[index]
                                            .chatId
                                            .toString(),
                                        receiverId: getUserId() ==
                                                chattedList[index]
                                                    .userId
                                                    .toString()
                                            ? chattedList[index]
                                                .receiverId
                                                .toString()
                                            : chattedList[index]
                                                .userId
                                                .toString(),
                                      ));
                                },
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(200),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(200),
                                        child: CircleAvatar(
                                          backgroundColor: Colors.transparent,
                                          child: Container(
                                            color: AppColors.lightGrey,
                                            height: size.height,
                                            width: size.width,
                                            child: Image.network(
                                                getUserId() ==
                                                        chattedList[index]
                                                            .userId
                                                            .toString()
                                                    ? chattedList[index]
                                                        .receiverUserImage
                                                        .toString()
                                                    : chattedList[index]
                                                        .senderUserImage
                                                        .toString(),
                                                errorBuilder: (context, url,
                                                        error) =>
                                                    Padding(
                                                      padding: EdgeInsets
                                                          .symmetric(
                                                              horizontal:
                                                                  size.width *
                                                                      0.0),
                                                      child: Image.asset(
                                                        ImageConstraint.prPic,
                                                        height: size.height,
                                                        width: size.width,
                                                      ),
                                                    ),
                                                fit: BoxFit.cover),
                                          ),
                                        ),
                                      ),
                                    ),

                                    ///Name
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                                getUserId() ==
                                                        chattedList[index]
                                                            .userId
                                                            .toString()
                                                    ? chattedList[index]
                                                        .rName
                                                        .toString()
                                                    : chattedList[index]
                                                        .sName
                                                        .toString(),
                                                style: DirectMessageConstraint
                                                    .chattedMessageNameText(
                                                        size)),
                                            Text(
                                                chattedList[index]
                                                            .chatType ==
                                                        "text"
                                                    ?
                                            EncryptionDecryption.decryptMessage(
                                               encrypt.Encrypted.fromBase64(
                                                        chattedList[index]
                                                        .chatMsg.toString().replaceAll(" ", "+")
                                            ))

                                                    : chattedList[index]
                                                                .chatType ==
                                                            "image"
                                                        ? "📷  Photo"
                                                        : chattedList[index]
                                                                    .chatType ==
                                                                "video"
                                                            ? "🎥  Video"
                                                            : chattedList[index]
                                                                        .chatType ==
                                                                    "doc"
                                                                ? "📃  Document"
                                                                : chattedList[index].chatType ==
                                                                        "docx"
                                                                    ? "📃  Document"
                                                                    : chattedList[index].chatType ==
                                                                            "pdf"
                                                                        ? "📄  PDF"
                                                                        : "",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: DirectMessageConstraint
                                                    .chattedMessageMsgText(
                                                        size
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),

                                    /// Last Chatted Time
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: <Widget>[
                                        Text(a,
                                            style: DirectMessageConstraint
                                                .chattedMessageTimeText(
                                                    size)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                    ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.06, vertical: size.height * 0.03),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        AppUtils.instance.pushScreen(context, const UserList());
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(200),
                              color: AppColors.textFontColor2,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.textFontColor2,
                                  blurRadius: 2.0,
                                ),
                              ]),
                          child: Padding(
                            padding: EdgeInsets.all(size.width * 0.04),
                            child: Image.asset(
                              ImageConstraint.chatIcon,
                              width: size.width * 0.07,
                              // color: AppColors.textFontColor3,
                            ),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
