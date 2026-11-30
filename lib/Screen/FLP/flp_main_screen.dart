import 'package:flutter/material.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/appbar_global.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Utils/dotWidget.dart';
import 'all_bank_list.dart';
import 'foodism_point_redeemed_history.dart';
import 'getBalance.dart';
import 'payment_history.dart';
import 'transaction_referral.dart';
import 'withdraw_foodism_point.dart';
import 'withdraw_request_history.dart';

class FLPMainScreen extends StatefulWidget {
  final String? eligible;

  const FLPMainScreen({Key? key, this.eligible}) : super(key: key);

  @override
  State<FLPMainScreen> createState() => _FLPMainScreenState();
}

class _FLPMainScreenState extends State<FLPMainScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(
          size: size,
          context: context,
          name: StringConstraint.flp,
          backGroundColor: AppColors.scaffoldBackGroundColor,
          textColor: AppColors.appBarBlackText),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: ComponentConstraint.whiteDecoration,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.02,
                ),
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

                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: size.width * 0.03),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ///Transaction
                          TextWidget(
                              size: size,
                              text: StringConstraint.transaction,
                              image: ImageConstraint.transactionImage,
                              onTap: () {
                                AppUtils.instance.pushScreen(
                                    context, const TransactionReferral());
                              }),

                          borderWidget(size),

                          /// Manage Bank
                          TextWidget(
                              size: size,
                              text: StringConstraint.bankList,
                              image: ImageConstraint.manageBankImage,
                              onTap: () {
                                AppUtils.instance
                                    .pushScreen(context, const AllBankList());
                              }),

                          borderWidget(size),

                          TextWidget(
                              size: size,
                              text: StringConstraint.withdrawFoodismPoint,
                              image: ImageConstraint.withDrawPointImage,
                              onTap: () {
                                AppUtils.instance.pushScreen(
                                    context, const WithdrawFoodismPoint());
                              }),

                          borderWidget(size),

                          ///withdraw request history
                          TextWidget(
                              size: size,
                              text: StringConstraint.withdrawRequestHistory,
                              image: ImageConstraint.withDrawRequestHistory,
                              onTap: () {
                                AppUtils.instance.pushScreen(
                                    context, const WithDrawRequestHistory());
                              }),

                          borderWidget(size),

                          /// foodism point redeemed history
                          TextWidget(
                              size: size,
                              text:
                                  StringConstraint.foodismPointRedeemedHistory,
                              image: ImageConstraint.foodismPointRedeem,
                              onTap: () {
                                AppUtils.instance.pushScreen(context,
                                    const FoodismPointRedeemedHistory());
                              }),

                          borderWidget(size),

                          /// payment history
                          TextWidget(
                              size: size,
                              text: StringConstraint.paymentHistory,
                              image: ImageConstraint.paymentHistory,
                              onTap: () {
                                AppUtils.instance.pushScreen(
                                    context, const PaymentHistory());
                              }),

                          borderWidget(size),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container borderWidget(Size size) => Container(
        height: size.height * 0.0003,
        color: Colors.black87,
      );
}

class TextWidget extends StatelessWidget {
  const TextWidget({
    Key? key,
    required this.size,
    required this.text,
    required this.onTap,
    required this.image,
  }) : super(key: key);

  final Size size;
  final String text;
  final String image;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  height: size.height * 0.065,
                  decoration: BoxDecoration(
                      color: AppColors.lightRed,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: Image.asset(image),
                ),
                SizedBox(width: size.width * 0.03),
                Text(
                  text,
                  style: TextStyle(
                      fontFamily: AppFont.latoSemiBold,
                      // fontWeight: FontWeight.w500,
                      fontSize: size.width * 0.045),
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: Colors.black87,
              size: size.height * 0.025,
            )
          ],
        ),
      ),
    );
  }
}
