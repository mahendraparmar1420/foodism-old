import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Constraint/font_constraint.dart';


import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/appbar_global.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/noLeadingSpaceFormatter.dart';
import '../../Burger Menu/Utils/text_field_widget.dart';
import '../all_bank_list.dart';
import '../model/bloc/bank_add_bloc.dart';
import '../model/entity/bank_add_request.dart';
import '../model/state/bank_add_state.dart';

class AddBank extends StatefulWidget {
  const AddBank({Key? key, required this.value}) : super(key: key);

  final int value;

  @override
  State<AddBank> createState() => _AddBankState();
}

class _AddBankState extends State<AddBank> {
  bool accountPrimary = false;
  FocusNode myFocusNodeBankName = new FocusNode();
  FocusNode myFocusNodeAccountHolderName = new FocusNode();
  FocusNode myFocusNodeAccountNumber = new FocusNode();
  FocusNode myFocusNodeIfscCode = new FocusNode();
  FocusNode myFocusNodeBranchName = new FocusNode();
  FocusNode myFocusNodeBranchCode = new FocusNode();
  FocusNode myFocusNodeUPI = new FocusNode();


  TextEditingController branchNameController = TextEditingController();
  TextEditingController ifscCodeController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountHolderNameController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController branchCodeController = TextEditingController();
  TextEditingController upiController = TextEditingController();

  UserBankAddRequest userBankAddRequest = UserBankAddRequest();
  UserBankAddBloc userBankAddBloc = UserBankAddBloc();


  bankAddListener() {
    userBankAddBloc.bankState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          Navigator.pop(context);
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (context)=>AllBankList()));
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    bankAddListener();
    print(widget.value);

    if (widget.value < 1) {
      accountPrimary = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(size: size, context: context, name: StringConstraint.addBank, backGroundColor: AppColors.scaffoldBackGroundColor, textColor: AppColors.appBarBlackText),
backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
    // color: AppColors.textFontColor2,
    child: Column(children: [

      Expanded(
          child: Container(
            width: size.width,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
          child: _bankListAdd(size),
        ),
      )),
    ]),
      ),
      bottomNavigationBar: Container(
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        new BoxShadow(
          color: Colors.black45,
          blurRadius: 1.5,
        ),
      ],
    ),
    child: Padding(
      padding: EdgeInsets.only(
          top: size.height * 0.015, left: size.width * 0.04,
          bottom: size.height * 0.025, right: size.width * 0.04
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              AppUtils.instance.popScreen(context);
            },
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.appRedColor),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              height: size.height * 0.07,
              width: size.width * 0.43,
              child: Center(
                child: Text(
                  StringConstraint.cancel,
                  style: TextStyle(
                      color: AppColors.appRedColor,
                      fontFamily: AppFont.latoRegular,
                      fontSize: size.width * 0.05),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {

              if (allTextFieldEmpty(val: true) == true) {
                userBankAddRequest.accountHolderName =
                    accountHolderNameController.text;
                userBankAddRequest.bankName = bankNameController.text;
                userBankAddRequest.accountNumber =
                    accountNumberController.text;
                userBankAddRequest.bankIfscCode = ifscCodeController.text;
                userBankAddRequest.bankBranchName =
                    branchNameController.text;
                userBankAddRequest.bankBranchCode =
                    branchCodeController.text;
                userBankAddRequest.bankUPI = upiController.text ;
                userBankAddRequest.isPrimary =
                    accountPrimary == true ? "1" : "0";
                print(userBankAddRequest.toJson());
                userBankAddBloc.userBankListDS(userBankAddRequest: userBankAddRequest);
              }

            },
            child: Container(
              decoration: BoxDecoration(
                  color: allTextFieldEmpty(val: false) == true
                      ? AppColors.primaryColor
                      : AppColors.lightGrey,
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              height: size.height * 0.07,
              width: size.width * 0.43,
              child: Center(
                child: Text(
                  StringConstraint.add,
                  style: TextStyle(
                      color: allTextFieldEmpty(val: false) == true
                          ? Colors.white
                          : Colors.black,
                      fontFamily: AppFont.latoRegular,
                      fontSize: size.width * 0.05),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
      ),
    );
  }

  ///Main Widget With Bloc
  Widget _bankListAdd(Size size) => StreamBuilder<UserBankAddState>(
      stream: userBankAddBloc.bankState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: CustomLoader(size: size.width * 0.2),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return bankListAdd(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return bankListAdd(size);
        }
        return bankListAdd(size);
      });

  /// Main Widget
  Widget bankListAdd(Size size) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///Account Holder Name
          QueListTextField(
            textCapitalization: TextCapitalization.characters,

            myFocusNode: myFocusNodeAccountHolderName,
            labelText: StringConstraint.enterAccountHolderName,
            controller: accountHolderNameController,
            read: false,
            iconCheck: true,
            textInputType: TextInputType.name,
            inputFormatters: [ NoLeadingSpaceFormatter(),
              FilteringTextInputFormatter.deny(REGEX_EMOJI),
              FilteringTextInputFormatter.allow(RegExp(r"[a-z A-Z]")),],
            onTap: () {
              if (myFocusNodeAccountHolderName.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context)
                    .requestFocus(myFocusNodeAccountHolderName);
              } else {
                FocusScope.of(context)
                    .requestFocus(myFocusNodeAccountHolderName);
              }
            },
          ),

          ///Bank Name
          QueListTextField(
            textCapitalization: TextCapitalization.characters,
            myFocusNode: myFocusNodeBankName,
            labelText: StringConstraint.enterBankName,
            controller: bankNameController,
            read: false,
            iconCheck: true,
            textInputType: TextInputType.name,
            inputFormatters: [ NoLeadingSpaceFormatter(),
              FilteringTextInputFormatter.deny(REGEX_EMOJI),
              FilteringTextInputFormatter.allow(RegExp(r"[a-z A-Z]")),],
            onTap: () {
              if (myFocusNodeBankName.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context).requestFocus(myFocusNodeBankName);
              } else {
                FocusScope.of(context).requestFocus(myFocusNodeBankName);
              }
            },
          ),

          ///Account Number
          QueListTextField(
            textCapitalization: TextCapitalization.none,
            myFocusNode: myFocusNodeAccountNumber,
            labelText: StringConstraint.enterAccountNumber,
            controller: accountNumberController,
            read: false,
            iconCheck: true,
inputFormatters: [  LengthLimitingTextInputFormatter(17),
  NoLeadingSpaceFormatter(),
  FilteringTextInputFormatter.deny(REGEX_EMOJI),
  FilteringTextInputFormatter.allow(RegExp(r"[0-9]") ),],
            textInputType: TextInputType.number,
            onTap: () {
              if (myFocusNodeAccountNumber.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context).requestFocus(myFocusNodeAccountNumber);
              } else {
                FocusScope.of(context).requestFocus(myFocusNodeAccountNumber);
              }
            },
          ),

          ///Ifsc Code
          QueListTextField(
            textCapitalization: TextCapitalization.characters,
            myFocusNode: myFocusNodeIfscCode,
            labelText: StringConstraint.enterIfscCode,
            controller: ifscCodeController,
            read: false,
            iconCheck: true,
            textInputType: TextInputType.name,
            inputFormatters: [ NoLeadingSpaceFormatter(),
              FilteringTextInputFormatter.deny(REGEX_EMOJI),
              FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9]")),],
            onTap: () {
              if (myFocusNodeIfscCode.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context).requestFocus(myFocusNodeIfscCode);
              } else {
                FocusScope.of(context).requestFocus(myFocusNodeIfscCode);
              }
            },
          ),

          ///Branch Name
          QueListTextField(
            textCapitalization: TextCapitalization.none,

            myFocusNode: myFocusNodeBranchName,
            labelText: StringConstraint.enterBranchName,
            controller: branchNameController,
            read: false,
            iconCheck: true,
            textInputType: TextInputType.name,
            inputFormatters: [ NoLeadingSpaceFormatter(),
              FilteringTextInputFormatter.deny(REGEX_EMOJI),
              FilteringTextInputFormatter.allow(RegExp(r"[a-z A-Z]")),],
            onTap: () {
              if (myFocusNodeBranchName.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context).requestFocus(myFocusNodeBranchName);
              } else {
                FocusScope.of(context).requestFocus(myFocusNodeBranchName);
              }
            },
          ),

          ///Branch code
          QueListTextField(
            textCapitalization: TextCapitalization.none,
            myFocusNode: myFocusNodeBranchCode,
            labelText: StringConstraint.enterBranchCode,
            controller: branchCodeController,
            read: false,
            iconCheck: false,
            textInputType: TextInputType.name,
            inputFormatters: [ NoLeadingSpaceFormatter(),
              FilteringTextInputFormatter.deny(REGEX_EMOJI),
              FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9]")),],
            onTap: () {
              if (myFocusNodeBranchCode.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context).requestFocus(myFocusNodeBranchCode);
              } else {
                FocusScope.of(context).requestFocus(myFocusNodeBranchCode);
              }
            },
          ),

          /// Add Bank UPI
          QueListTextField(
            textCapitalization: TextCapitalization.none,
            myFocusNode: myFocusNodeUPI,
            labelText: StringConstraint.enterUpi,
            controller: upiController,
            read: false,
            iconCheck: false,
            textInputType: TextInputType.emailAddress,
            inputFormatters: [ NoLeadingSpaceFormatter(),
              FilteringTextInputFormatter.deny(REGEX_EMOJI),
            ],
            onTap: () {
              if (myFocusNodeUPI.hasFocus == false) {
                SystemChannels.textInput.invokeListMethod("TextInput.hide");
                FocusScope.of(context).requestFocus(myFocusNodeUPI);
              } else {
                FocusScope.of(context).requestFocus(myFocusNodeUPI);
              }
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.08, vertical: size.height * 0.004),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Account Type",
                  style: TextStyle(
                      fontSize: size.width * 0.05,
                      fontFamily: AppFont.cooperMdBT),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
            ),
            child: Row(
              children: [
                Checkbox(
                  activeColor: AppColors.appRedColor,
                  value: accountPrimary,
                  onChanged: (bool? val) {
                    if (widget.value >= 1) {
                      setState(() {
                        accountPrimary = val!;
                      });
                    }
                  },
                ),
                Text(
                  StringConstraint.primary,
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontFamily: AppFont.latoRegular,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  allTextFieldEmpty({required bool val}) {
    ///Account Holder Name
    if (accountHolderNameController.text.isEmpty) {
      val == true
          ? StringConstraint.holderNameException.showToast(context)
          : "";

      return false;
    }

    ///Account Holder Bank Name
    else if (bankNameController.text.isEmpty) {
      val == true ? StringConstraint.bankNameException.showToast(context) : "";
      return false;
    }

    ///Account Holder Number
    else if (accountHolderNameController.text.isEmpty) {
      val == true
          ? StringConstraint.accountNumberException.showToast(context)
          : "";
      return false;
    }

    ///Account Holder IFSC code
    else if (ifscCodeController.text.isEmpty) {
      val == true ? StringConstraint.ifscCodeException.showToast(context) : "";
      return false;
    }

    ///Account holder Branch Name
    else if (branchNameController.text.isEmpty) {
      val == true
          ? StringConstraint.branchNameException.showToast(context)
          : "";
      return false;
    }
    ///Upi Id Validator
    else if(upiController.text.isNotEmpty)
      {
        if(!RegExp("[a-zA-Z0-9\\.\\-]{2,256}\\@[a-zA-Z][a-zA-Z]{2,64}").hasMatch(upiController.text)) {
          val == true
              ? StringConstraint.upiIdValidation.showToast(context)
              : "";
          return false;
        }
      }
    return true;
  }
}
