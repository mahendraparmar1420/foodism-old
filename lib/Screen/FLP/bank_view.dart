import 'package:flutter/material.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/bankdetails_rows.dart';
import 'package:foodism/Utils/button_ui.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import 'all_bank_list.dart';
import 'model/bloc/changePrimary_bloc.dart';
import 'model/entity/bank_list_response.dart';
import 'model/state/changePrimary_state.dart';

class BankView extends StatefulWidget {
  const BankView({Key? key, required this.bankView}) : super(key: key);
  final UserBankList bankView;

  @override
  State<BankView> createState() => _BankViewState();
}

TextEditingController accountHolderNameController = TextEditingController();

class _BankViewState extends State<BankView> {
  ChangePrimaryAccountBloc changePrimaryAccountBloc =
      ChangePrimaryAccountBloc();

  @override
  void initState() {
    super.initState();
    bankListListener();
  }

  bankListListener() {
    changePrimaryAccountBloc.changeAccountState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          Navigator.pop(context);
          Navigator.pop(context);
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => const AllBankList()));
        } else {}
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
          name: StringConstraint.bankDetails,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: Column(children: [
        Container(
          width: size.width,
          decoration: ComponentConstraint.whiteDecoration,
          child: _mainWidget(size),
        )
      ]),
    );
  }

  Widget _mainWidget(Size size) => StreamBuilder<ChangePrimaryState>(
      stream: changePrimaryAccountBloc.changeAccountState,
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
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.05,
        vertical: size.height * 0.015,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            StringConstraint.accountInformation,
            style: TextStyle(
                fontSize: size.width * 0.05, fontFamily: AppFont.cooperMdBT),
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
            child: Container(
              color: AppColors.primaryColor,
              width: size.width,
              height: size.height * 0.002,
            ),
          ),

          ///Bank name
          BankDetailsRows(
              text1: StringConstraint.bankName,
              text2: widget.bankView.bankName!.toUpperCase()),

          SizedBox(
            height: size.height * 0.023,
          ),

          ///Account Holder Name
          BankDetailsRows(
              text1: StringConstraint.accountHolderName,
              text2: widget.bankView.accountHolderName!),

          SizedBox(
            height: size.height * 0.023,
          ),

          ///Account Number
          BankDetailsRows(
              text1: StringConstraint.accountNumber,
              text2: widget.bankView.accountNumber!),

          SizedBox(
            height: size.height * 0.023,
          ),

          ///Ifsc code
          BankDetailsRows(
              text1: StringConstraint.ifscCode,
              text2: widget.bankView.bankIfscCode!.toUpperCase()),

          SizedBox(
            height: size.height * 0.023,
          ),

          ///Bank branch name
          BankDetailsRows(
              text1: StringConstraint.branchName,
              text2: widget.bankView.bankBranchName!),

          SizedBox(
            height: size.height * 0.023,
          ),

          /// UPI ID
          widget.bankView.upiID == null
              ? const BankDetailsRows(text1: StringConstraint.upiID, text2: "N/A")
              : BankDetailsRows(
                  text1: StringConstraint.upiID,
                  text2: widget.bankView.upiID.toString()),

          SizedBox(
            height: size.height * 0.023,
          ),

          ///Branch code
          widget.bankView.bankBranchCode == null
              ? Container()
              : BankDetailsRows(
                  text1: StringConstraint.branchCode,
                  text2: widget.bankView.bankBranchCode.toString()),

          widget.bankView.bankBranchCode == null
              ? Container()
              : SizedBox(
                  height: size.height * 0.023,
                ),

          ///Account Type
          widget.bankView.isPrimary == 0
              ? Container()
              : const BankDetailsRows(
                  text1: StringConstraint.accountType, text2: "Primary"),

          SizedBox(
            height: size.height * 0.023,
          ),

          widget.bankView.isPrimary == 1
              ? Container()
              : Center(
                  child: ButtonUI(
                    text: "Set as Primary",
                    textColor: Colors.white,
                    cardBackgroundColor: AppColors.primaryColor,
                    isIcon: false,
                    onTap: () {
                      changePrimaryAccountBloc.userBankListDS(
                          bankId: widget.bankView.id.toString());
                    },
                    width: size.width * 0.5,
                  ),
                )
        ],
      ),
    );
  }
}
