import 'package:flutter/material.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
class CustomProgressIndicator extends StatelessWidget {
  const CustomProgressIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _size = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: () async => false,
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(_size.width / 3),
        child: Container(
          height: _size.height / 7,
          decoration: BoxDecoration(
              color: AppColors.appRedColor, borderRadius: BorderRadius.circular(15)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
              Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: AppColors.appRedColor,
                  size: _size.width * 0.02,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5),
                child: Text(
                  "Loading",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12, color: Colors.grey.shade200),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}