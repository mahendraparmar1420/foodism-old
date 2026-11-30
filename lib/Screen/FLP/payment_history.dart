/// File Name : payment_history.dart
/// Created by: Aatman Shah
/// Created Date : 9-JAN-2022
/// Purpose : payment history
import 'package:flutter/material.dart';
import 'package:foodism/Screen/FLP/getPaymentHistoryBalance.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:intl/intl.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/dotWidget.dart';
import '../../no_data_found.dart';

import 'model/bloc/payment_history_bloc.dart';
import 'model/entity/payment_history_response.dart';
import 'model/state/payment_history_state.dart';

class PaymentHistory extends StatefulWidget {
  const PaymentHistory({Key? key}) : super(key: key);

  @override
  State<PaymentHistory> createState() => _PaymentHistoryState();
}

class _PaymentHistoryState extends State<PaymentHistory> {
  List<PaymenthistoryData> paymentHistoryList = [];

  PaymentHistoryBloc paymentHistoryBloc = PaymentHistoryBloc();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //dataAdd();
    paymentHistoryBloc.paymentHistoryDS();
    referralListener();
  }

  var totalAmount = 0.0;

  referralListener() {
    print("A1");
    paymentHistoryBloc.paymentHistoryState.listen((value) async {
      print("A2");
      if (value.isCompleted()) {
        print("A3");
        if (value.data!.success == true) {
          print("A4");
          paymentHistoryList = value.data!.data!;
          for (int i = 0; i < paymentHistoryList.length; i++) {
            totalAmount = totalAmount +
                (double.parse(paymentHistoryList[i].flpPoints.toString()) *
                    double.parse(
                        paymentHistoryList[i].flpPointsValue.toString()));
          }
          setState(() {
            print(totalAmount.toStringAsFixed(2));
          });
        } else {
          print("A5");
        }
      }
      if (value.isError()) {
        print("A6");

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
          name: StringConstraint.paymentHistory,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: size.width,
              decoration: ComponentConstraint.whiteDecoration,
              child: Padding(
                padding: EdgeInsets.only(
                    //  left: size.width * 0.03,
                    //  right: size.width * 0.03,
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
          ),
        ],
      ),
    );
  }

  Widget _mainWidget(Size size) => StreamBuilder<PaymentHistoryState>(
      stream: paymentHistoryBloc.paymentHistoryState,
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
          return NoDataFoundColumn(text: StringConstraint.noDataFound);
        }

        return mainWidget(size);
      });

  Widget mainWidget(Size size) {
    return paymentHistoryList.isEmpty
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
        : Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
            child: Column(
              children: [
                PaymentHistoryBalance(
                    size: size, totalEarned: totalAmount.toStringAsFixed(2)),
                Padding(
                  padding: EdgeInsets.only(
                      top: size.height * 0.02, bottom: size.height * 0.01),
                  child: const MySeparator(color: Colors.grey),
                ),
                // SizedBox(height: size.height * 0.03),
                ListView.builder(
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemCount: paymentHistoryList.length,
                  itemBuilder: (context, index) {
                    var strToDateTime = DateFormat('hh:mm').format(
                        DateTime.parse(paymentHistoryList[index]
                                .createdAt
                                .toString())
                            .toLocal());
                    // final convertLocal = strToDateTime.toLocal();
                    var date = DateFormat('dd/MM/yyyy').format(DateTime.parse(
                        paymentHistoryList[index].createdAt.toString()));
                    var amount = double.parse(
                            paymentHistoryList[index].flpPoints.toString()) *
                        double.parse(paymentHistoryList[index]
                            .flpPointsValue
                            .toString());

                    print("amount is ${amount}");
                    return Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        "${paymentHistoryList[index].bankName}",
                                        style: FlpConstraint.flpTextHeader(
                                            size: size,
                                            color: AppColors.textFontColor1)),
                                    Text(
                                        paymentHistoryList[index]
                                                    .accountNumber!
                                                    .length <=
                                                5
                                            ? paymentHistoryList[index]
                                                .accountNumber!
                                            : "XXXXX${paymentHistoryList[index].accountNumber!.substring(paymentHistoryList[index].accountNumber!.length - 5)}",
                                        style: FlpConstraint.flpTextHeader(
                                            size: size,
                                            color: AppColors.textFontColor1)),
                                    Text("$date $strToDateTime",
                                        // textAlign: TextAlign.start,
                                        style: FlpConstraint.flpText(
                                            size: size,
                                            color: AppColors.fontColor)),
                                  ],
                                ),
                              ),
                            ),

                            // Expanded(
                            //   flex: 2,
                            //
                            //   child: Container(
                            //     child: Text(
                            //       //  "this is not a table",
                            //         historyList[index].notes.toString() == "null" ? "": historyList[index].notes.toString() ,
                            //         textAlign: TextAlign.start,
                            //         style:FlpConstraint.flpText(size: size,color: AppColors.textFontColor1)),
                            //   ),
                            // ),

                            Expanded(
                              flex: 2,
                              child: Container(
                                child: Text(
                                    paymentHistoryList[index]
                                        .accountHolderName
                                        .toString(),
                                    textAlign: TextAlign.end,
                                    style: FlpConstraint.flpText(
                                        size: size,
                                        color: AppColors.textFontColor1)),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Container(
                                child: Text("₹${amount.toString()}",
                                    textAlign: TextAlign.end,
                                    style: FlpConstraint.flpText(
                                        size: size,
                                        color: AppColors.textFontColor1)),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.015),
                          child: borderWidget(size),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
  }

  Container borderWidget(Size size) => Container(
        height: size.height * 0.0003,
        color: Colors.black87,
      );

// dataAdd() {
//   TransactionDetails.add(ModelReferral(
//     type: "Credit",
//     amount: "200",
//     name: "User Registration",
//     time: "05 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Credit",
//     amount: "100",
//     name: "50 Reaction",
//     time: "09 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Credit",
//     amount: "200",
//     name: "User Registration",
//     time: "10 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Credit",
//     amount: "50",
//     name: "50 Unique View",
//     time: "12 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Debit",
//     amount: "200",
//     name: "Redeem Reward",
//     time: "15 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Debit",
//     amount: "100",
//     name: "Redeem Reward",
//     time: "17 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Credit",
//     amount: "200",
//     name: "Registration",
//     time: "19 May 2022",
//   ));
//   TransactionDetails.add(ModelReferral(
//     type: "Credit",
//     amount: "200",
//     name: "Registration",
//     time: "05 May 2022",
//   ));
// }

}
