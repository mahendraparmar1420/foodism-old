import 'package:flutter/material.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/string_constraint.dart';

class PaymentHistoryBalance extends StatefulWidget {
  const PaymentHistoryBalance(
      {Key? key, required this.size, required this.totalEarned})
      : super(key: key);

  final Size size;
  final String totalEarned;

  @override
  State<PaymentHistoryBalance> createState() => _PaymentHistoryBalanceState();
}

class _PaymentHistoryBalanceState extends State<PaymentHistoryBalance> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return mainWidget();
  }

  ///Main Widget With Bloc
  // Widget _mainWidget() => StreamBuilder<GetUserBalanceState>(
  //     stream: userBalanceBloc.getUserBalanceState,
  //     builder: (context, snapshot) {
  //       if (snapshot.data?.isLoading() ?? false) {
  //         return Padding(
  //           padding: const EdgeInsets.only(top: 15.0),
  //           child: CustomLoader(size: widget.size.width * 0.2),
  //         );
  //       }
  //       if (snapshot.data?.isCompleted() ?? false) {
  //         return mainWidget();
  //       }
  //       if (snapshot.data?.isError() ?? false) {
  //         return mainWidget();
  //       }
  //       return mainWidget();
  //     });

  Widget mainWidget() {
    return Column(
      children: [
        Container(
            decoration: BoxDecoration(
                color: AppColors.lightRed,
                border: Border.all(color: AppColors.primaryColor, width: 3),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            // width: widget.size.width * 0.87,
            height: widget.size.height * 0.13,
            child: Padding(
              padding:   EdgeInsets.all(widget.size.width * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        StringConstraint.totalEarned,
                        style: TextStyle(
                            fontSize: widget.size.width * 0.055,
                            fontFamily: AppFont.cooperMdBT),
                      ),
                      Text("₹${widget.totalEarned}",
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
