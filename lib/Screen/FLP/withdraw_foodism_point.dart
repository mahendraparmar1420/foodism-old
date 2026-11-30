import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/shared_preferences_constraint.dart';
import 'package:foodism/Screen/FLP/withdraw_request_history.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/dotWidget.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/tab_controller.dart';
import 'flp_text_field_widget.dart';
import 'getBalance.dart';
import 'model/bloc/user_redeem_bloc.dart';
import 'model/entity/user_redeem_request.dart';
import 'model/state/user_redeem_state.dart';

class WithdrawFoodismPoint extends StatefulWidget {
  const WithdrawFoodismPoint({Key? key}) : super(key: key);

  @override
  State<WithdrawFoodismPoint> createState() => _WithdrawFoodismPointState();
}

class _WithdrawFoodismPointState extends State<WithdrawFoodismPoint> {
  TextEditingController redeemPointController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  FocusNode myFocusNodeRedeem = FocusNode();
  FocusNode myFocusNodeNote = FocusNode();

  UserRedeemRequest userRedeemRequest = UserRedeemRequest();
  UserRedeemBloc userRedeemBloc = UserRedeemBloc();

  @override
  void initState() {
    super.initState();
    userRedeemListener();
  }

  userRedeemListener() {
    userRedeemBloc.userRedeemState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          //  Navigator.pop(context);
          Navigator.pop(context);
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const WithDrawRequestHistory()));
        } else {
          if (value.data!.fail == false) {
            value.data?.message?.showToast(context);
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
      appBar: buildAppBar(
          size: size,
          context: context,
          name: StringConstraint.withdrawFoodismPoint,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: size.width,
              decoration: ComponentConstraint.whiteDecoration,
              child: Padding(
                padding: EdgeInsets.only(top: size.height * 0.03),
                child: Column(
                  children: [
                    ///Get User Balance
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: size.width * 0.04),
                      child: userBalance(size: size),
                    ),

                    Padding(
                      padding: EdgeInsets.only(
                          top: size.height * 0.02, bottom: size.height * 0.01),
                      child: const MySeparator(color: Colors.grey),
                    ),

                    _mainWidget(size),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  ///Main Widget With Bloc
  Widget _mainWidget(Size size) => StreamBuilder<UserRedeemState>(
      stream: userRedeemBloc.userRedeemState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: CustomLoader(size: size.width * 0.2),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(size);
        }
        return mainWidget(size);
      });

  Widget mainWidget(Size size) {
    return
        //   transactionList.isEmpty
        //     ?
        //   Container(
        //   height: size.height * 0.7,
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     children: [
        //       Image.asset(
        //         ImageConstraint.noDataFound,
        //         width: size.width * 0.55,
        //       ),
        //       Text(
        //         StringConstraint.noDataFound,
        //         style: TextStyle(
        //           fontWeight: FontWeight.bold,
        //           fontSize: size.width * 0.05,
        //           fontFamily: AppFont.loraRegular,
        //         ),
        //       )
        //     ],
        //   ),
        // ) :
        Flexible(
            child: Column(
      children: [
        SizedBox(height: size.height * 0.00),
        FLPTextField(
          myFocusNode: myFocusNodeRedeem,
          labelText: StringConstraint.enterRedeemPoints,
          controller: redeemPointController,
          read: false,
          iconCheck: true,
          textInputType: TextInputType.number,
          inputFormatters: [
            NoLeadingSpaceFormatter(),
            LengthLimitingTextInputFormatter(8),
            FilteringTextInputFormatter.deny(REGEX_EMOJI),
            FilteringTextInputFormatter.allow(RegExp(r"[0-9]") ),
          ],
          onTap: () {
            if (myFocusNodeRedeem.hasFocus == false) {
              SystemChannels.textInput.invokeListMethod("TextInput.hide");
              FocusScope.of(context).requestFocus(myFocusNodeRedeem);
            } else {
              FocusScope.of(context).requestFocus(myFocusNodeRedeem);
            }
          },
        ),
        SizedBox(height: size.height * 0.0),
        FLPTextField(
          myFocusNode: myFocusNodeNote,
          labelText: StringConstraint.note,
          controller: noteController,
          read: false,
          iconCheck: false,
          textInputType: TextInputType.name,
          inputFormatters: [
            NoLeadingSpaceFormatter(),
            FilteringTextInputFormatter.deny(REGEX_EMOJI),
          ],
          onTap: () {
            if (myFocusNodeNote.hasFocus == false) {
              SystemChannels.textInput.invokeListMethod("TextInput.hide");
              FocusScope.of(context).requestFocus(myFocusNodeNote);
            } else {
              FocusScope.of(context).requestFocus(myFocusNodeNote);
            }
          },
        ),
        SizedBox(height: size.height * 0.03),
        InkWell(
          onTap: () {
            if (allTextFieldEmpty(val: true) == true) {
              userRedeemRequest.flpPoint = redeemPointController.text;
              userRedeemRequest.note =
                  noteController.text.isEmpty ? "" : noteController.text;

              userRedeemBloc.userRedeemDS(userRedeemRequest: userRedeemRequest);
            }
            //   AppUtils.instance.pushScreen(context, FLPMainScreen());
          },
          child: Container(
            decoration: BoxDecoration(
                color: allTextFieldEmpty(val: false) == true ? AppColors.primaryColor :
                    AppColors.scaffoldBackGroundColor,
                borderRadius: const BorderRadius.all(Radius.circular(10))),
            height: size.height * 0.06,
            width: size.width * 0.4,
            child: Center(
              child: Text(
                StringConstraint.redeem,
                style: FlpConstraint.foodismPointTextStyle(
                    size,
                     allTextFieldEmpty(val: false) == true ? Colors.white :
                    Colors.grey),
              ),
            ),
          ),
        ),
        ],
    ));
  }

  allTextFieldEmpty({required bool val}) {
    /// redeem point
    if (redeemPointController.text.isEmpty) {
      val == true
          ? StringConstraint.pleaseEnterRedeemPoint.showToast(context)
          : "";
      return false;
    }
    else {
      if (int.parse(Provider
          .of<GetBalanceController>(context, listen: false)
          .balanceValue
          .toString()) <= int.parse(SharedPref.localStorage.getString(SharedPrefConstraint.minBalance).toString())) {
        val == true
            ? StringConstraint.notShouldToRefer.showToast(context)
            : "";
        return false;
      }
    }
    return true;
  }
}
