import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Utils/noLeadingSpaceFormatter.dart';

class TextFieldQue extends StatefulWidget {
  const TextFieldQue({Key? key,this.myFocusNode,this.controller,this.que1,this.que2}) : super(key: key);

  final TextEditingController? controller;
  final FocusNode ? myFocusNode;
  final String? que1;
  final String? que2;
  @override
  State<TextFieldQue> createState() => _TextFieldQueState();
}

class _TextFieldQueState extends State<TextFieldQue> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.07,
          vertical: size.width * 0.03),
      child: Container(
          child: Column(
            children: [
              Container(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.que1.toString(),
                        style:B2BConstraint.b2BQueTextStyle(size)),
                    SizedBox(
                        child: SizedBox(
                          width: size.width * 0.01, // your of space
                        )),
                    Text(widget.que2.toString(),
                        style: B2BConstraint.b2BQueTextStyle(size)),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.01),
              Container(
                // height: size.height * 0.1,
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(size.width * 0.01),
                  color: Colors.grey.shade200,
                ),
                child: TextField(
                    maxLines: 4,
                    style: TextStyle(
                        fontFamily: AppFont.latoRegular,
                        fontSize: size.width * 0.04,
                        color: AppColors.textFontColor1),
                    focusNode: widget.myFocusNode,
                    cursorColor: AppColors.textFontColor1,
                    controller: widget.controller,
                    inputFormatters: [
                      NoLeadingSpaceFormatter(),
                      FilteringTextInputFormatter.deny(REGEX_EMOJI),
                    ],
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.fromLTRB(
                          size.width * 0.02,
                          size.width * 0.02,
                          0,
                          size.width * 0.02),
                      border: UnderlineInputBorder(
                        //  borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(
                          5.0,
                        ),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        // borderSide: BorderSide.none,

                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                            width: 2,
                            color: AppColors.textFontColor2),

                        //   borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(
                          10.0,
                        ),
                      ),
                    )),
              ),
            ],
          )),
    );
  }
}
