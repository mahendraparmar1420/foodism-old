import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Screen/Profile%20View/user_profile_view.dart';
import 'package:foodism/chatModule/DatabaseHelper/databaseHelper.dart';
import 'package:foodism/chatModule/model/bloc/start_chat_bloc.dart';
import 'package:foodism/chatModule/model/entity/start_chat_response.dart';
import 'package:foodism/chatModule/select_image.dart';
import 'package:intl/intl.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:sticky_grouped_list/sticky_grouped_list.dart';
import 'package:substring_highlight/substring_highlight.dart';
import '../Constraint/component_constraint.dart';
import '../Constraint/image_constraint.dart';
import '../Constraint/shared_preferences_constraint.dart';
import '../Constraint/string_constraint.dart';
import '../Screen/Main Display/main_home.dart';
import '../Utils/app_utils.dart';
import '../Utils/bottomNavigationController.dart';
import '../Utils/custom_loader.dart';
import '../Utils/share_pref.dart';
import '../Utils/tab_controller.dart';
import '../main.dart';
import 'DatabaseHelper/encrypt_decrypt.dart';
import 'chatUtils.dart';
import 'chatted_user_list.dart';
import 'full_screen_image.dart';
import 'model/entity/start_chat_response.dart';
import 'modal/message.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

final _fireStore = FirebaseFirestore.instance;

GroupedItemScrollController itemScrollController =
    GroupedItemScrollController();
double alignment = 0;

final ItemPositionsListener itemPositionsListener =
    ItemPositionsListener.create();

scrollTo(index) => itemScrollController.scrollTo(
    index: index, duration: const Duration(microseconds: 1));

ScrollController singleChildScrollController = ScrollController();
String? fullName;

class ChatScreen extends StatefulWidget {
  String? chatId;
  final String? receiverId;
  final String? userName;
  static const id = "chat_screen";
  // final String? navigator;

  ChatScreen({
    Key? key,
    this.chatId,
    this.receiverId,
    this.userName,
    // this.navigator
  }) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

IOStore _ioStore = IOStore();

class _ChatScreenState extends State<ChatScreen> {
  ProgressDialog? pd;

  final _auth = FirebaseAuth.instance;
  String loggedInUser =
      _ioStore.prefInstance.getString(SharedPrefConstraint.userName).toString();
  String loggedUserId =
      _ioStore.prefInstance.getString(SharedPrefConstraint.userID).toString();
  final messageTextController = TextEditingController();

  StartChatBloc startChatBloc = StartChatBloc();
  startChatDataShow startChat = startChatDataShow();
  var textFieldValue;

  ///Start Chat Listener
  StartChatState() {
    startChatBloc.startChatState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          setState(() {});
          startChat = value.data!.data!;
          widget.chatId = startChat.id.toString();
          Provider.of<DataProvider>(context, listen: false)
              .getChatId(widget.chatId);
          await DatabaseHelper.ApiCall(
            senderId: loggedUserId,
            recId: widget.receiverId.toString(),
            text: textFieldValue,
            SenderName: loggedInUser,
            ReceiverName: widget.userName.toString(),
            messageType: "text",
            roomId: widget.chatId.toString(),
          );
        } else {}
      }
      if (value.isError()) {
        if (value.error == DioErrorType.response) {}
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    print("Receiver User id is ${widget.receiverId}");
    //  print("Navigator file is ${widget.navigator}");
    print("chat id is ${widget.chatId}");
    fullName = widget.userName.toString();
    super.initState();
    get();
    getCurrentUser();
    SharedPref.localStorage
        .setString(SharedPrefConstraint.notificationCheck, "false");
  }

  get() async {
    if (mounted) {
      Provider.of<DataProvider>(context, listen: false).roomId = "ROOM_1";
    }
  }

  @override
  void dispose() {
    SharedPref.localStorage
        .setString(SharedPrefConstraint.notificationCheck, "true");

    super.dispose();
  }

  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
  }

  void getCurrentUser() async {
    final user = _auth.currentUser;
    if (user != null) {}
  }

  @override
  Widget build(BuildContext context) {
    pd = ProgressDialog(context: context);
    Size size = MediaQuery.of(context).size;
    return WillPopScope(
        onWillPop: () async {
          SharedPref.localStorage
              .setString(SharedPrefConstraint.notificationCheck, "true");

          // if (widget.navigator == "Profile") {
          //   AppUtils.instance.pushScreen(
          //       context,
          //       UserProfileView(
          //         profileName: widget.userName.toString(),
          //         id: widget.receiverId,
          //         navigator: "Chat",
          //       ));
          // } else {
          Navigator.of(context).pushAndRemoveUntil(
              PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: const ChattedUserList()), (context) {
            return false;
          });
          return false;
          // }
          //
          //
          //   widget.navigator == "Profile" ?
          //
          // //  AppUtils.instance.popScreen(context) :
          //
          //   AppUtils.instance.pushScreen(context, UserProfileView(profileName: widget.userName.toString(),id: widget.receiverId,)) :
          //   // Navigator.of(context).pushAndRemoveUntil(
          //   //     PageTransition(
          //   //         type: PageTransitionType.leftToRight,
          //   //         child:  UserProfileView(profileName: widget.userName.toString(),id: widget.receiverId,)), (context) {
          //   //   return false;
          //   // }) :
          //   Navigator.of(context).pushAndRemoveUntil(
          //       PageTransition(
          //           type: PageTransitionType.leftToRight,
          //           child: const ChattedUserList()), (context) {
          //     return false;
          //   });
          return false;
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar:
          // AppBar(
          //   centerTitle: false,
          //   titleSpacing: 0.0,
          //   // backgroundColor: AppColors.appBarColor,
          //   elevation: 2,
          //   leading: Container(
          //       child: InkWell(
          //           onTap: () {
          //             SharedPref.localStorage.setString(
          //                 SharedPrefConstraint.notificationCheck, "true");
          //             // if (widget.navigator == "Profile") {
          //             //   AppUtils.instance.pushScreen(
          //             //       context,
          //             //       UserProfileView(
          //             //           profileName: widget.userName.toString(),
          //             //           id: widget.receiverId,
          //             //           navigator: "Chat"));
          //             //   // AppUtils.instance.popScreen(context);
          //             //   // AppUtils.instance.popScreen(context);
          //             //
          //             // } else {
          //             Navigator.of(context).pushAndRemoveUntil(
          //                 PageTransition(
          //                     type: PageTransitionType.leftToRight,
          //                     child: const ChattedUserList()), (context) {
          //               return false;
          //             });
          //             //  }
          //
          //             //AppUtils.instance.popScreen(context) :
          //             // Navigator.of(context).pushAndRemoveUntil(
          //             //     PageTransition(
          //             //         type: PageTransitionType.leftToRight,
          //             //         child:  UserProfileView(profileName: widget.userName.toString(),id: widget.receiverId,)), (context) {
          //             //   return false;
          //             // }) :
          //           },
          //           child: Icon(
          //             Icons.arrow_back,
          //             size: size.width * 0.07,
          //           ))),
          //   title: InkWell(
          //     onTap: () {
          //       AppUtils.instance.pushScreen(
          //           context,
          //           UserProfileView(
          //             id: widget.receiverId,
          //             profileName: widget.userName.toString(), value: 'Home',
          //
          //             //navigator: "Chat"
          //           ),
          //           isReplace: true);
          //     },
          //     child: Container(
          //       // color: Colors.yellow,
          //       child: Text(
          //         widget.userName.toString(),
          //         style: TextStyle(fontFamily: AppFont.latoSemiBold),
          //       ),
          //     ),
          //   ),
          //   backgroundColor: AppColors.textFontColor2,
          //
          // ),
          AppBar(
            backgroundColor: AppColors.scaffoldBackGroundColor,
            centerTitle: false,
            titleSpacing: 0.0,
            elevation: 0.0,
            automaticallyImplyLeading: false,
            // leading: Container(
            //     child: InkWell(
            //         onTap: () {
            //           SharedPref.localStorage.setString(
            //               SharedPrefConstraint.notificationCheck, "true");
            //           // if (widget.navigator == "Profile") {
            //           //   AppUtils.instance.pushScreen(
            //           //       context,
            //           //       UserProfileView(
            //           //           profileName: widget.userName.toString(),
            //           //           id: widget.receiverId,
            //           //           navigator: "Chat"));
            //           //   // AppUtils.instance.popScreen(context);
            //           //   // AppUtils.instance.popScreen(context);
            //           //
            //           // } else {
            //           Navigator.of(context).pushAndRemoveUntil(
            //               PageTransition(
            //                   type: PageTransitionType.leftToRight,
            //                   child: const ChattedUserList()), (context) {
            //             return false;
            //           });
            //           //  }
            //
            //           //AppUtils.instance.popScreen(context) :
            //           // Navigator.of(context).pushAndRemoveUntil(
            //           //     PageTransition(
            //           //         type: PageTransitionType.leftToRight,
            //           //         child:  UserProfileView(profileName: widget.userName.toString(),id: widget.receiverId,)), (context) {
            //           //   return false;
            //           // }) :
            //         },
            //         child: Icon(
            //           Icons.arrow_back,
            //           size: size.width * 0.07,
            //         ))),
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
                            child: MainHomeScreen()),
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
                InkWell(
                  onTap: () {
                    AppUtils.instance.pushScreen(
                        context,
                        UserProfileView(
                          id: widget.receiverId,
                          profileName: widget.userName.toString(), value: 'Home',

                          //navigator: "Chat"
                        ),
                        isReplace: true);
                  },
                  child: Text(
                    capitalizeAllSentence(widget.userName.toString()),
                    style: TextStyle(
                      fontFamily: AppFont.latoRegular,letterSpacing: 0.5,
                      fontSize: size.width * 0.055,
                      color: AppColors.appBarBlackText,
                      fontWeight: FontWeight.w600,),
                  ),
                )
              ],
            ),
            actions: [
              ///PopUp Menu
              PopupMenuButton(
                  icon:  Icon(
                    Icons.more_vert,
                    color: AppColors.primaryColor,
                  ),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      child: Text(
                        "Clear Chat",
                      ),
                      value: 2,
                      onTap: () {
                        Future.delayed(
                            const Duration(seconds: 0),
                                () => showDialog<void>(
                              context: context,
                              barrierDismissible: false,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text(
                                      StringConstraint.clearChat,
                                      style: DirectMessageConstraint
                                          .directMessageTopText(size)),
                                  content: Text(
                                      StringConstraint
                                          .areYouSureYouWantToClearChat,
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
                                                BorderRadius.all(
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

                                        ///Clear Chat Button
                                        InkWell(
                                          onTap: () async {
                                            await FirebaseFirestore
                                                .instance
                                                .collection("chats")
                                                .doc(widget.chatId)
                                                .collection("messages")
                                                .get()
                                                .then((querySnapshot) {
                                              for (var doc
                                              in querySnapshot
                                                  .docs) {
                                                DatabaseHelper
                                                    .changeMessageStatus(
                                                    roomId: widget
                                                        .chatId,
                                                    fieldName:
                                                    loggedUserId,
                                                    value: 'true',
                                                    dataId: doc.id);

                                                // deleteMessage(
                                                //     roomId: widget
                                                //         .chatId,
                                                //     dataId: doc.id);

                                                try {
                                                  DatabaseHelper
                                                      .LastMsgApiCall(
                                                    roomId:
                                                    widget.chatId,
                                                    text: "",
                                                    recId: widget
                                                        .receiverId,
                                                    messageType:
                                                    EncryptionDecryption
                                                        .encryptMessage(
                                                        "text"),
                                                  );
                                                } catch (e) {
                                                  debugPrint(
                                                      e.toString());
                                                }
                                              }
                                            });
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
                                                  BorderRadius.all(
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
                                                        .clearChatButton,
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
                    )
                  ])
            ],
          ),
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Flexible(
                  fit: FlexFit.loose,
                  child: MessagesStream(
                    senderUser: loggedInUser,
                    roomId: widget.chatId, //startChat.id.toString(),
                    //  userEmail: loggedInUser,
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 8.0, horizontal: 15.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: AppColors.textFontColor2, width: 1),
                              borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Expanded(
                                child: TextField(
                                  style: TextStyle(
                                      fontFamily: AppFont.latoRegular,
                                      color: AppColors.fontColor),
                                  cursorColor: AppColors.textFontColor2,
                                  controller: messageTextController,
                                  onChanged: (value) {
                                    textFieldValue = value;
                                    //Do something with the user input.
                                  },
                                  decoration: InputDecoration(
                                    suffixIcon: InkWell(
                                      onTap: () {
                                        sendImage(
                                          context,
                                          chatId: widget.chatId,
                                          senderName: loggedInUser,
                                          senderId: loggedUserId,
                                          receiverId: widget.receiverId,
                                          receiverName: widget.userName,
                                          // receiverImage: widget.userImage,
                                          // isGroup: widget.isGroup,
                                          // receiverNumber: widget.number,
                                          //  blockBy: widget.blockby,
                                          // chatBackgroundImage:
                                          //widget.chatBackgroundImage,
                                        );
                                        //  chooseFromGalleryOrCamera("cover");
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: size.width * 0.03,
                                            vertical: size.height * 0.012),
                                        child: Image.asset(
                                          ImageConstraint.attach,
                                          height: 2,
                                          color: AppColors.fontColor,
                                        ),
                                      ),
                                    ),
                                    // suffixIcon: Icon(Icons.att),
                                    contentPadding: EdgeInsets.symmetric(
                                        vertical: size.height * 0.015,
                                        horizontal: size.width * 0.03),
                                    hintText: 'Message',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Container(
                          child: InkWell(
                            onTap: () async {

                              if (messageTextController.text.isNotEmpty) {
                                if (widget.chatId == "null") {
                                  await StartChatApiCall(
                                      recId: widget.receiverId);

                                  /// start chat listener
                                  StartChatState();
                                  setState(() {});
                                }
                                await DatabaseHelper.ApiCall(
                                  senderId: loggedUserId,
                                  recId: widget.receiverId.toString(),
                                  text: textFieldValue,
                                  SenderName: loggedInUser,
                                  ReceiverName: widget.userName.toString(),
                                  messageType: "text",
                                  roomId: widget.chatId.toString(),
                                );
                                messageTextController.clear();
                                setState(() {});
                              } else {}
                              setState(() {});
                            },
                            child: Container(
                              child: Icon(
                                Icons.send,
                                color: AppColors.textFontColor2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  /// start chat APi Call
  StartChatApiCall({String? recId}) async {
    try {
      startChatBloc.startChatDs(
        recId: recId,
      );
      setState(() {});
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}

class MessagesStream extends StatefulWidget {
  final String? roomId;
  final String? senderUser;
  const MessagesStream({Key? key, this.senderUser, this.roomId})
      : super(key: key);

  @override
  State<MessagesStream> createState() => _MessagesStreamState();
}

class _MessagesStreamState extends State<MessagesStream> {
  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
  }

  @override
  void dispose() {
    SharedPref.localStorage
        .setString(SharedPrefConstraint.notificationCheck, "true");

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: _fireStore
          .collection('chats')
          .doc(widget.roomId == "null"
              ? Provider.of<DataProvider>(context, listen: true).roomId
              : widget.roomId)
          .collection('messages')
          .orderBy("Created_at", descending: true)
          .snapshots(),
      builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (!snapshot.hasData) {
          return Center(
              child:
                  CustomLoader(size: MediaQuery.of(context).size.width * 0.2));
        }
        dynamic messages = snapshot.data!.docs;
        List date = [];
        List<MessageModel> messageWidgets = [];
        try {
          for (var messages in messages) {
            final snapshotId = messages.id;
            final messageText = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['text'])) ??
                "";
            final me = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['sender'])) ??
                "";
            final type = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['type'])) ??
                "";
            final receiver = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['receiver'])) ??
                "";
            final senderStatus = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['senderStatus'])) ??
                "";
            final receiverId = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['receiverId'])) ??
                "";
            final senderId = EncryptionDecryption.decryptMessage(
                    encrypt.Encrypted.fromBase64(messages['senderId'])) ??
                "";
            dynamic createdAtDate;
            dynamic text;
            var createdAt = messages['Created_at'].toDate();
            text = "${createdAt.day}-${createdAt.month}-${createdAt.year}";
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
            bool is24HoursFormat = MediaQuery.of(context).alwaysUse24HourFormat;
            String status = '';
            try {
              status = EncryptionDecryption.decryptMessage(
                      encrypt.Encrypted.fromBase64(messages[_ioStore
                          .prefInstance
                          .getString(SharedPrefConstraint.userID)
                          .toString()])) ??
                  "";
            } catch (e) {
              debugPrint(e.toString());
            }
            dynamic to12hours;
            dynamic to24hours;
            if (is24HoursFormat) {
              var utc = createdAt.toUtc().toLocal();
              to24hours = DateFormat('H:mm').format(utc);
            } else {
              var utc = createdAt.toUtc().toLocal();
              to12hours = DateFormat('h:mm a').format(utc);
            }

            final message = MessageModel(
              snapshotId: snapshotId,
              text: messageText,
              senderStatus: senderStatus,
              createdAtDate: createdAtDate,
              isMe: me == widget.senderUser,
              type: type,
              receiverName: receiver,
              receiverId: receiverId,
              status: status,
              senderId: senderId,
              createdAt: is24HoursFormat ? to24hours : to12hours,
            );

            if (status != 'true') {
              messageWidgets.add(message);

              /// #Search Add Messages in Provider List
              Provider.of<DataProvider>(context, listen: false).list(message);
            }
          }
        } catch (e) {
          debugPrint(e.toString());
        }
        return messageList(messageWidgets);
      },
    );
  }

  messageList(messageWidgets) {
    return messageWidgets.isEmpty
        ? const SizedBox.shrink()
        : StickyGroupedListView<MessageModel, DateTime>(
            initialScrollIndex: messageWidgets.length,
            elements: messageWidgets,
            addRepaintBoundaries: true,
            floatingHeader: true,
            itemPositionsListener: itemPositionsListener,
            itemScrollController: itemScrollController,
            addAutomaticKeepAlives: true,
            groupBy: (_) => DateTime(
              _.createdAtDate!.year,
              _.createdAtDate!.month,
              _.createdAtDate!.day,
            ),
            itemComparator: (element1, element2) =>
                element1.createdAtDate!.compareTo(element2.createdAtDate!),
            groupSeparatorBuilder: (_) => Padding(
              padding: const EdgeInsets.only(left: 120, right: 120),
              child: Card(
                  child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  DateTime(_.createdAtDate!.year, _.createdAtDate!.month,
                              _.createdAtDate!.day) !=
                          DateTime(DateTime.now().year, DateTime.now().month,
                              DateTime.now().day)
                      ? DateFormat('MMM, dd, yyyy')
                          .format(DateTime(_.createdAtDate!.year,
                              _.createdAtDate!.month, _.createdAtDate!.day))
                          .toString()
                      : "Today",
                  textAlign: TextAlign.center,
                ),
              )),
            ),
            indexedItemBuilder: (context, _, index) {
              if (messageWidgets.length - 1 == index) {
                SchedulerBinding.instance.addPostFrameCallback((c) {
                  scrollTo(_.type.toString() == "image" ? index : index);
                });
              }
              return SizedBox(
                child: InkWell(
                  onTap: () {
                    SystemChannels.textInput.invokeMethod('TextInput.hide');
                  },
                  onLongPress: () {
                    if (_.isMe || _.type == 'text') {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          elevation: 0,
                          content: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              /// Copy
                              _.type == 'text' && _.senderStatus != "delete"
                                  ? button(() async {
                                      Navigator.pop(context);
                                      await ChatUtils.copyMessage(_.text);
                                    }, "copy")
                                  : _.type == "text" &&
                                          !_.isMe &&
                                          _.senderStatus == "delete"
                                      ? button(() async {
                                          Navigator.pop(context);
                                          await ChatUtils.copyMessage(_.text);
                                        }, "copy")
                                      : _.type == "text" &&
                                              _.isMe &&
                                              _.senderStatus == "delete"
                                          ? SizedBox.shrink()
                                          : SizedBox.shrink(),

                              ///Delete
                              _.isMe
                                  ? button(() async {
                                      if (_.isMe &&
                                          _.senderStatus != "delete") {
                                        // if (_.senderId ==
                                        //     IOStore().prefInstance.getString(
                                        //         KeyConstants.userId)) {
                                        Navigator.pop(context);

                                        DatabaseHelper.changeMessageStatus(
                                            roomId: widget.roomId,
                                            fieldName: "senderStatus",
                                            value: 'delete',
                                            dataId: _.snapshotId);
                                        if (messageWidgets.length ==
                                            index + 1) {
                                          try {
                                            DatabaseHelper.LastMsgApiCall(
                                                roomId: widget.roomId,
                                                text: EncryptionDecryption
                                                    .encryptMessage(
                                                        "This message was deleted!"),
                                                recId: _.receiverId,
                                                messageType: "text");
                                          } catch (e) {
                                            debugPrint(e.toString());
                                          }
                                        }
                                      } else if (_.isMe &&
                                          _.senderStatus == "delete") {
                                        Navigator.pop(context);

                                        print("else if ${_.senderStatus}");
                                        await deleteMessage(
                                            roomId: widget.roomId,
                                            dataId: _.snapshotId);
                                      }
                                    }, "delete")
                                  : const SizedBox.shrink(),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                  child: MessageBubble(
                    snapId: _.snapshotId,
                    receiver: _.receiverName,
                    isMe: _.isMe,
                    text: _.text,
                    type: _.type,
                    createdAt: _.createdAt,
                    senderStatus: _.senderStatus,
                  ),
                ),
              );
            },
          );
  }

  Widget button(onPress, text) {
    return InkWell(
        onTap: onPress,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
              width: MediaQuery.of(context).size.width, child: Text(text)),
        ));
  }
}

deleteMessage({required roomId, required dataId}) async {
  try {
    ///Delete Message
    await FirebaseFirestore.instance
        .collection("chats")
        .doc(roomId)
        .collection("messages")
        .doc(dataId)
        .delete();
  } catch (e) {
    debugPrint(e.toString());
  }
}

class MessageBubble extends StatelessWidget {
  final String? snapId;
  final String? sender;
  final String? text;
  final String? createdAt;
  final String? type;
  final String? receiver;
  final String? senderStatus;

  bool isMe;

  MessageBubble({
    this.snapId,
    this.sender,
    this.text,
    this.type,
    this.receiver,
    this.senderStatus,
    required this.isMe,
    this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    ProgressDialog pd = ProgressDialog(context: context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 8.0),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ///Container

              Flexible(
                child: Padding(
                  padding: isMe
                      ? const EdgeInsets.only(left: 70.0)
                      : const EdgeInsets.only(right: 70.0),
                  child: Container(
                    decoration: decoration(isMe, 'text'),
                    child: type == 'text'

                        ///Text Message Delete
                        ? messageShow(
                            isMe, senderStatus, text, createdAt, context)
                        : isMe && senderStatus == "delete"
                            ? messageShow(
                                isMe, senderStatus, text, createdAt, context)
                            : InkWell(
                                onTap: () async {
                                  if (type == "image" || type == "video") {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                FullScreenImage(
                                                  userName: fullName,
                                                  url: text.toString(),
                                                  type: type,
                                                )));
                                  }
                                  if (type == "doc" || type == "pdf") {
                                    pd.show(
                                      max: 10,
                                      msg: "please Wait",
                                      borderRadius: 10,
                                      valuePosition: ValuePosition.center,
                                      progressBgColor: AppColors.appRedColor,
                                      progressValueColor:
                                          AppColors.scaffoldBackGroundColor,
                                    );
                                    await ChatUtils.downloadFile(
                                        imgUrl: text,
                                        fileType: type,
                                        isShare: false,
                                        isOpen: true);
                                    pd.close();
                                  }
                                },
                                child: Stack(
                                    alignment: Alignment.bottomRight,
                                    children: [
                                      ///Image, Video, Doc, PDF
                                      dataWidget(isMe, text, context),

                                      ///Time
                                      Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Container(
                                          color: isMe
                                              ? AppColors.textFontColor2
                                              : AppColors.containerColor1,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(1.0),
                                                child: Text(
                                                  '$createdAt',
                                                  style: TextStyle(
                                                      //current user == me message background white else message background black
                                                      fontSize: 12,
                                                      color: isMe
                                                          ? AppColors
                                                              .containerColor1
                                                          : AppColors
                                                              .fontColor),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ]),
                              ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  decoration(isMe, type) {
    return BoxDecoration(
      borderRadius: isMe
          ? const BorderRadius.only(
              topLeft: Radius.circular(30),
              bottomLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            )
          : const BorderRadius.only(
              topRight: Radius.circular(30),
              topLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
      color: isMe ? AppColors.textFontColor2 : AppColors.containerColor1,
    );
  }

  ///Delete Message
  messageShow(isMe, senderStatus, text, createdAt, context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: SubstringHighlight(
                  text: isMe && senderStatus == 'delete'
                      ? "This message was deleted"
                      : text.toString(),
                  textStyle: TextStyle(
                    color: isMe
                        ? AppColors.textFontColor3
                        : AppColors.textFontColor1,
                    fontSize: 16,
                  ),
                  caseSensitive: false,
                  words: false,
                  textStyleHighlight: TextStyle(
                    color: Colors.amber[700],
                  ),
                  terms: ['', ''],

                  // term: Provider.of<DataProvider>(context, listen: true)
                  //     .searchText,
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$createdAt',
                    style: TextStyle(
                        fontSize: 10,
                        color: isMe
                            ? AppColors.containerColor1
                            : AppColors.fontColor),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  ///Left Right Decoration With Image, Video, PDF, Doc
  dataWidget(isMe, text, context) {
    if (type == "image") {
      return CachedNetworkImage(
          imageUrl: '$text',
          height: 200,
          width: 200,
          // height: 200,
          //   width: //MediaQuery.of(context).size.width / 1.8,
          imageBuilder: (context, imageProvider) => Container(
              height: 200,
              width: 200,
              // height: 200,//MediaQuery.of(context).size.height / 4,
              // width: 200,//MediaQuery.of(context).size.width / 1.8,
              decoration: BoxDecoration(
                borderRadius: isMe
                    ? const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      )
                    : const BorderRadius.only(
                        topRight: Radius.circular(30),
                        topLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                color: Colors.transparent,
                border: Border.all(
                    color: isMe
                        ? AppColors.textFontColor2
                        : AppColors.containerColor1,
                    width: 2),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              )));
    }
    if (type == "video") {
      return Container(
        //color: Colors.red,
        decoration: decoration(isMe, 'video'),

        // decoration: BoxDecoration(
        //   borderRadius: isMe
        //       ? const BorderRadius.only(
        //     topLeft: Radius.circular(30),
        //     bottomLeft: Radius.circular(30),
        //     topRight: Radius.circular(30),
        //   )
        //       : const BorderRadius.only(
        //     topRight: Radius.circular(30),
        //     topLeft: Radius.circular(30),
        //     bottomRight: Radius.circular(30),
        //   ),
        //   color: Colors.transparent,
        //   border: Border.all(
        //       color: isMe ? AppColors.textFontColor2 : const Color(0xffCDC9C3),
        //       width: 2),
        // ),
        height: MediaQuery.of(context).size.height * 0.06,
        width: MediaQuery.of(context).size.width / 1.8,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(0.0),
              child: Icon(
                Icons.play_arrow,
                color:
                    isMe ? AppColors.textFontColor3 : AppColors.textFontColor1,

                //  color: Colors.white,
                size: MediaQuery.of(context).size.width * 0.08,
              ),
            ),
            Text(
              "Video",
              style: TextStyle(
                  color: isMe
                      ? AppColors.textFontColor3
                      : AppColors.textFontColor1,

                  //  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: MediaQuery.of(context).size.width * 0.04),
            )
          ],
        ),
      );
    }
    if (type == "pdf") {
      return Container(
        height: 200,
        width: 200,
        // height: 200,//MediaQuery.of(context).size.height / 4,
        // width: 200,//MediaQuery.of(context).size.width / 1.8,
        decoration: BoxDecoration(
          borderRadius: isMe
              ? const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                )
              : const BorderRadius.only(
                  topRight: Radius.circular(30),
                  topLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
          color: Colors.transparent,
          border: Border.all(
              color:
                  isMe ? AppColors.textFontColor2 : AppColors.containerColor1,
              width: 2),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: isMe
                  ? const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    )
                  : const BorderRadius.only(
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
              child: Container(
                child: const PDF(pageFling: false,fitPolicy: FitPolicy.BOTH,).cachedFromUrl(
                  text,
                  placeholder: (progress) => Center(child: Text('$progress %')),
                  errorWidget: (error) => Center(child: Text(error.toString())),
                ),
              ),
            ),
            Container(
              color: Colors.transparent,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: isMe
                          ? const BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                            )
                          : const BorderRadius.only(
                              bottomRight: Radius.circular(30),
                            ),

                      border: Border.all(
                          color:
                          isMe ? AppColors.textFontColor2 : AppColors.containerColor1,
                          width: 2),
                      color: isMe
                          ? AppColors.textFontColor2
                          : AppColors.containerColor1,
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            type == "doc" ? Icons.article : Icons.picture_as_pdf,
                            color: isMe
                                ? AppColors.textFontColor3
                                : AppColors.textFontColor1,
                            size: MediaQuery.of(context).size.width * 0.08,
                          ),
                        ),
                        Text(
                          type == "doc" ? "Document" : "PDF",
                          style: TextStyle(
                              color: isMe
                                  ? AppColors.textFontColor3
                                  : AppColors.textFontColor1,
                              fontWeight: FontWeight.w600,
                              fontSize: MediaQuery.of(context).size.width * 0.04),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

      //   Container(
      //   //color: Colors.red,
      //
      //   decoration: BoxDecoration(
      //     borderRadius: isMe
      //         ? const BorderRadius.only(
      //             topLeft: Radius.circular(30),
      //             bottomLeft: Radius.circular(30),
      //             topRight: Radius.circular(30),
      //           )
      //         : const BorderRadius.only(
      //             topRight: Radius.circular(30),
      //             topLeft: Radius.circular(30),
      //             bottomRight: Radius.circular(30),
      //           ),
      //     color: Colors.transparent,
      //     // border: Border.all(
      //     //     color: isMe
      //     //         ? AppColors.textFontColor2
      //     //         : const Color(0xffCDC9C3),
      //     //     width: 2),
      //   ),
      //   height: MediaQuery.of(context).size.height * 0.2,
      //   width: MediaQuery.of(context).size.width / 1.8,
      //   child:
      //
      //   // PDF().cachedFromUrl(
      //   //   text,
      //   //   placeholder: (progress) => Center(child: Text('$progress %')),
      //   //   errorWidget: (error) => Center(child: Text(error.toString())),
      //   // )
      //
      //
      //   Row(
      //     children: [
      //       Padding(
      //         padding: const EdgeInsets.all(8.0),
      //         child: Icon(
      //           type == "doc" ? Icons.article : Icons.picture_as_pdf,
      //           color:
      //               isMe ? AppColors.textFontColor3 : AppColors.textFontColor1,
      //           size: MediaQuery.of(context).size.width * 0.08,
      //         ),
      //       ),
      //       Text(
      //         type == "doc" ? "Document" : "PDF",
      //         style: TextStyle(
      //             color: isMe
      //                 ? AppColors.textFontColor3
      //                 : AppColors.textFontColor1,
      //             fontWeight: FontWeight.w600,
      //             fontSize: MediaQuery.of(context).size.width * 0.04),
      //       )
      //     ],
      //   ),
      // );
    }
    if (type == "doc" ) {
        return Container(
          //color: Colors.red,

          decoration: BoxDecoration(
            borderRadius: isMe
                ? const BorderRadius.only(
              topLeft: Radius.circular(30),
              bottomLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            )
                : const BorderRadius.only(
              topRight: Radius.circular(30),
              topLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            color: Colors.transparent,
            // border: Border.all(
            //     color: isMe
            //         ? AppColors.textFontColor2
            //         : const Color(0xffCDC9C3),
            //     width: 2),
          ),
          height: MediaQuery.of(context).size.height * 0.06,
          width: MediaQuery.of(context).size.width / 1.8,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(
                  type == "doc" ? Icons.article : Icons.picture_as_pdf,
                  color:
                  isMe ? AppColors.textFontColor3 : AppColors.textFontColor1,
                  size: MediaQuery.of(context).size.width * 0.08,
                ),
              ),
              Text(
                type == "doc" ? "Document" : "PDF",
                style: TextStyle(
                    color: isMe
                        ? AppColors.textFontColor3
                        : AppColors.textFontColor1,
                    fontWeight: FontWeight.w600,
                    fontSize: MediaQuery.of(context).size.width * 0.04),
              )
            ],
          ),
        );
      }
    else {
      return Container();
    }
  }
}
