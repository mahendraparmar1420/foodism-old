import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/FLP/bank_view.dart';

import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';
import 'package:foodism/Utils/buildRedButton.dart';

import '../../Constraint/font_constraint.dart';
import '../../Utils/custom_loader.dart';
import '../../no_data_found.dart';
import 'Add Bank/add_bank_screen.dart';
import 'edit_bank.dart';
import 'model/bloc/bank_list_bloc.dart';
import 'model/entity/bank_list_response.dart';
import 'model/entity/model_referral.dart';
import 'model/state/bank_list_state.dart';

class AllBankList extends StatefulWidget {
  const AllBankList({Key? key}) : super(key: key);

  @override
  State<AllBankList> createState() => _AllBankListState();
}

class _AllBankListState extends State<AllBankList> {
  List<ModelBankList> bankList = [];

  final UserBankListBloc userBankListBloc = UserBankListBloc();
  List<UserBankList> userBankList = [];

  @override
  void initState() {
    super.initState();
    userBankListBloc.userBankListDS();
    bankListListener();
  }

  bankListListener() {
    userBankListBloc.bankState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          userBankList = value.data!.data!;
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
      appBar: buildAppBar(size: size, context: context, name: StringConstraint.bankList, backGroundColor: AppColors.scaffoldBackGroundColor, textColor: AppColors.appBarBlackText),

      body: Column(
        children: [
          Container(
            width: size.width,
            decoration: ComponentConstraint.whiteDecoration,
            child: _buildBankListView(size),
          ),
        ],
      ),
    );
  }

  Widget _buildBankListView(Size size) => StreamBuilder<UserBankListState>(
      stream: userBankListBloc.bankState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: CustomLoader(size: size.width * 0.2),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return buildBankListView(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return userBankList.isNotEmpty
              ? CustomLoader(size: size.width * 0.2)
              : const NoDataFoundColumn(text: StringConstraint.noDataFound);
        }
        return buildBankListView(size);
      });

  Widget buildBankListView(Size size) {
    return SingleChildScrollView(

      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
        child: Column(
          children: [
            ListView.builder(
                shrinkWrap: true,
                itemCount: userBankList.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.005,
                    ),
                    child: InkWell(
                      onTap: () {
                        AppUtils.instance.pushScreen(context, BankView(bankView: userBankList[index]));
                      },
                      child: Card(
                        color:
                        // userBankList[index].isPrimary == 1
                        //     ? AppColors.lightRed :
                             Colors.white,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.01,
                              vertical: size.height * 0.005),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      userBankList[index].bankName.toString().toUpperCase(),
                                      style: TextStyle(
                                        fontFamily: AppFont.latoSemiBold,
                                        fontSize: size.width * 0.045,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: size.height * 0.005),
                                      child: Text(
                                        userBankList[index]
                                            .accountNumber
                                            .toString(),
                                        style: TextStyle(
                                          fontFamily: AppFont.latoRegular,
                                          fontSize: size.width * 0.04,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      userBankList[index].bankIfscCode.toString(),
                                      style: TextStyle(
                                        fontFamily: AppFont.latoRegular,
                                        fontSize: size.width * 0.04,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: size.height * 0.08,
                                // color: Colors.purple,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    userBankList[index].isPrimary == 1 ? Container(
                                      decoration: BoxDecoration(
                                          color: AppColors.primaryColor,
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                      child: Padding(
                                        padding:  EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                                        child: Text("Primary",style: TextStyle(color: Colors.white),),
                                      ),
                                    ) : Container(),
                                    InkWell(
                                        onTap: () {
                                          AppUtils.instance
                                              .pushScreen(context, EditBank(editBankList: userBankList[index],));
                                        },
                                        child: const Icon(Icons.edit)),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
            buildButton(
              size: size,
              widthSize: 0.9,
              heightSize: 0.06,
              fontSize: 0.05,
              onTap: () {
                AppUtils.instance.pushScreen(
                    context,
                    AddBank(
                      value: userBankList.length,
                    ));
              },
              text: StringConstraint.addBank,
              icon: true,
            )
          ],
        ),
      ),
    );
  }
}
