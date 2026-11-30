import 'package:flutter/material.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/main.dart';
import 'package:provider/provider.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/tab_controller.dart';
import 'model/bloc/getUserBalance_bloc.dart';
import 'model/entity/getUserBalanceResponse.dart';
import 'model/state/getUserBalance_State.dart';

class userBalance extends StatefulWidget {
  const userBalance({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  State<userBalance> createState() => _userBalanceState();
}

class _userBalanceState extends State<userBalance> {
  UserBalanceBloc userBalanceBloc = UserBalanceBloc();
  GetUserBalance getUserBalance = GetUserBalance();

  @override
  void initState() {
    super.initState();
    userBalanceBloc.getUserBalanceDS();
    getBalanceListener();
  }

  getBalanceListener() {
    userBalanceBloc.getUserBalanceState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          getUserBalance = value.data!.data!;
          Provider.of<GetBalanceController>(context, listen: false)
              .changeBalance(getUserBalance.totalAvailableFLPPoints);
          SharedPref.localStorage.setInt(SharedPrefConstraint.userBalance,
              value.data!.data!.totalAvailableFLPPoints!);
          SharedPref.localStorage.setString(SharedPrefConstraint.minBalance,
              value.data!.data!.minWithdrawalPoints!.toString());
        } else {}
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _mainWidget();
  }

  ///Main Widget With Bloc
  Widget _mainWidget() => StreamBuilder<GetUserBalanceState>(
      stream: userBalanceBloc.getUserBalanceState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: CustomLoader(size: widget.size.width * 0.2),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget();
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget();
        }
        return mainWidget();
      });

  mainWidget() {
    return Column(
      children: [
        Container(
            decoration: BoxDecoration(
                color: AppColors.lightRed,
                border: Border.all(color: AppColors.primaryColor, width: 3),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            height: widget.size.height * 0.13,
            child: Padding(
              padding: EdgeInsets.all(widget.size.width * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        StringConstraint.totalRewardsEarned,
                        style: TextStyle(
                            fontSize: widget.size.width * 0.055,
                            fontFamily: AppFont.cooperMdBT),
                      ),
                      Text(
                          "${Provider.of<GetBalanceController>(context, listen: true).balanceValue} Points",
                          style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: widget.size.width * 0.07,
                              fontFamily: AppFont.latoSemiBold))
                    ],
                  ),
                  Image.asset(ImageConstraint.coins)
                ],
              ),
            )),
      ],
    );
  }
}
