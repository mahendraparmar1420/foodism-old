import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:intl/intl.dart';

import '../../Constraint/image_constraint.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/dotWidget.dart';
import '../../no_data_found.dart';
import 'getBalance.dart';
import 'model/bloc/referral_transaction_bloc.dart';
import 'model/entity/referral_transaction_response.dart';
import 'model/entity/model_referral.dart';
import 'model/state/referral_transaction_state.dart';

class TransactionReferral extends StatefulWidget {
  const TransactionReferral({Key? key}) : super(key: key);

  @override
  State<TransactionReferral> createState() => _TransactionReferralState();
}

class _TransactionReferralState extends State<TransactionReferral> {
  List<ModelReferral> TransactionDetails = [];

  List<ReferralTransaction> transactionList = [];

  ReferralTransactionBloc referralTransactionBloc = ReferralTransactionBloc();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dataAdd();
    referralTransactionBloc.referTransactionDS();
    referralListener();
  }

  referralListener() {
    referralTransactionBloc.referralState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          transactionList = value.data!.data!;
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
          name: StringConstraint.transactionHistory,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      //  backgroundColor: AppColors.scaffoldBackGroundColor,
      body: Container(
        width: size.width,
        decoration: ComponentConstraint.whiteDecoration,
        child: Padding(
          padding: EdgeInsets.only(
              left: size.width * 0.03,
              right: size.width * 0.03,
              top: size.height * 0.01),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _mainWidget(size),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _mainWidget(Size size) => StreamBuilder<ReferralTransactionState>(
      stream: referralTransactionBloc.referralState,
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
          return const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }

        return mainWidget(size);
      });

  Widget mainWidget(Size size) {
    return transactionList.isEmpty
        ? Container(
            height: size.height * 0.7,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ImageConstraint.noDataFound,
                  width: size.width * 0.55,
                ),
                Text(
                  StringConstraint.noDataFound,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: size.width * 0.05,
                    fontFamily: AppFont.loraRegular,
                  ),
                )
              ],
            ),
          )
        : Column(
            children: [
              userBalance(size: size),
              Padding(
                padding: EdgeInsets.only(
                    top: size.height * 0.02, bottom: size.height * 0.01),
                child: const MySeparator(color: Colors.grey),
              ),
              ListView.builder(
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemCount: transactionList.length,
                  itemBuilder: (context, index) {
                    var strToDateTime = DateTime.parse(
                        transactionList[index].createdAt.toString());
                    final convertLocal = strToDateTime.toLocal();
                    var date = DateFormat('dd-MMM-yyyy').format(DateTime.parse(
                        transactionList[index].createdAt.toString()));
                    return Padding(
                      padding: EdgeInsets.only(top: size.height * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              color: AppColors.lightGrey,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: size.height * 0.01,
                                    horizontal: size.width * 0.02),
                                child: Text(date,
                                    style: TextStyle(
                                        fontFamily: AppFont.latoSemiBold)),
                              )),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.01),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                    transactionList[index]
                                        .referenceType
                                        .toString(),
                                    style: TextStyle(
                                        fontFamily: AppFont.latoSemiBold,
                                        fontSize: size.width * 0.045)),
                                Text(
                                    transactionList[index].flpPoints.toString(),
                                    style: TextStyle(
                                        fontFamily: AppFont.latoSemiBold,
                                        fontSize: size.width * 0.045,
                                        color: transactionList[index]
                                                    .type!
                                                    .toLowerCase() ==
                                                "credit"
                                            ? Colors.green
                                            : Colors.red)),
                              ],
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.only(bottom: size.height * 0.01),
                            child: Container(
                              height: size.height * 0.002,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
            ],
          );
  }

  dataAdd() {
    TransactionDetails.add(ModelReferral(
      type: "Credit",
      amount: "200",
      name: "User Registration",
      time: "05 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Credit",
      amount: "100",
      name: "50 Reaction",
      time: "09 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Credit",
      amount: "200",
      name: "User Registration",
      time: "10 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Credit",
      amount: "50",
      name: "50 Unique View",
      time: "12 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Debit",
      amount: "200",
      name: "Redeem Reward",
      time: "15 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Debit",
      amount: "100",
      name: "Redeem Reward",
      time: "17 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Credit",
      amount: "200",
      name: "Registration",
      time: "19 May 2022",
    ));
    TransactionDetails.add(ModelReferral(
      type: "Credit",
      amount: "200",
      name: "Registration",
      time: "05 May 2022",
    ));
  }
}
