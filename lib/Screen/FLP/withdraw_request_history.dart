import 'package:flutter/material.dart';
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
import 'getBalance.dart';
import 'model/bloc/redeem_point_request_history_bloc.dart';
import 'model/entity/redeem_point_request_history_response.dart';
import 'model/state/redeem_point_request_history_state.dart';


class WithDrawRequestHistory extends StatefulWidget {
  const WithDrawRequestHistory({Key? key}) : super(key: key);

  @override
  State<WithDrawRequestHistory> createState() => _WithDrawRequestHistoryState();
}

class _WithDrawRequestHistoryState extends State<WithDrawRequestHistory> {


  List<UserPointRedeemRequestHistoryList> transactionList = [];

  RedeemPointRequestHistoryListBloc redeemPointRequestHistoryBloc = RedeemPointRequestHistoryListBloc();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //dataAdd();
    redeemPointRequestHistoryBloc.redeemRequestHistoryDS();
    referralListener();
  }

  referralListener() {
    redeemPointRequestHistoryBloc.redeemRequestHistoryState.listen((value) async {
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
      appBar: buildAppBar(size: size, context: context, name: StringConstraint.withdrawRequestHistory, backGroundColor: AppColors.scaffoldBackGroundColor, textColor: AppColors.appBarBlackText),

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

  Widget _mainWidget(Size size) => StreamBuilder<RedeemPointRequestHistoryListState>(
      stream: redeemPointRequestHistoryBloc.redeemRequestHistoryState,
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
    return
      transactionList.isEmpty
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
        :
      Padding(
        padding:  EdgeInsets.symmetric(horizontal: size.width * 0.04),
        child: SingleChildScrollView(
          child: Column(
            children: [
              userBalance(size: size),
              Padding(
                padding:  EdgeInsets.only(top: size.height*0.02,bottom: size.height * 0.01),
                child: const MySeparator(color: Colors.grey),
              ),
              Padding(
                padding:  EdgeInsets.only(top: size.height *0.03),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,

                      child: Container(
                        child: Text(
                            StringConstraint.date,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                                fontFamily: AppFont.latoSemiBold,
                                fontSize: size.width * 0.045)),
                      ),
                    ),


                    Expanded(
                      flex: 2,

                      child: Container(
                        child: Text(
                            StringConstraint.remarks,
                            // textAlign: TextAlign.center,
                            style:TextStyle(
                                fontFamily: AppFont.latoSemiBold,
                                fontSize: size.width * 0.045)),
                      ),
                    ),


                    Expanded(
                      flex: 1,

                      child: Container(
                        child: Text(
                            StringConstraint.points,
                            textAlign: TextAlign.end,
                            style:TextStyle(
                              color: AppColors.appRedColor,
                                fontFamily: AppFont.latoSemiBold,
                                fontSize: size.width * 0.045)),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:  EdgeInsets.symmetric(vertical: size.height *0.015),
                child: Container(height: 2,color: Colors.black,),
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
                    return Column(
                      children: [

                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                child: Text(
                                   date,
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        fontFamily: AppFont.latoRegular,
                                        fontSize: size.width * 0.042)),
                              ),
                            ),


                            Expanded(
                              flex: 2,

                              child: Container(
                                child: Text(
                                //  "this is not a table",
                                    transactionList[index].notes.toString() == "null" ? "": transactionList[index].notes.toString() ,
                                    // textAlign: TextAlign.center,
                                    style:FlpConstraint.flpText(size: size,color: AppColors.textFontColor1)),
                              ),
                            ),


                            Expanded(
                              flex: 1,

                              child: Container(
                                child: Text(
                                    transactionList[index].flpPoints.toString(),
                                    textAlign: TextAlign.end,
                                    style:TextStyle(
                                        color: AppColors.appRedColor,
                                        fontFamily: AppFont.latoRegular,
                                        fontSize: size.width * 0.045)),
                              ),
                            ),
                          ],
                        ),


                    Padding(
                    padding:  EdgeInsets.symmetric(vertical: size.height *0.015),
                    child: borderWidget(size),
                    ),
                      ],
                    );
                  },),
            ],
          ),
        ),
      );
  }

  Container borderWidget(Size size) => Container(height: size.height * 0.0003,color: Colors.black87,);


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

