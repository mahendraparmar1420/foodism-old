import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/font_constraint.dart';
import '../../../Utils/noLeadingSpaceFormatter.dart';

class QueListTextField extends StatefulWidget {
  const QueListTextField(
      {Key? key,
        this.controller,
        this.labelText,
        this.myFocusNode,
        this.onTap,
        required this.iconCheck,
        this.onChanged,
        required this.read,
        required this.textCapitalization,
        this.icon, required this.textInputType,required this.inputFormatters})
      : super(key: key);

  final IconData? icon;
  final TextEditingController? controller;
  final String? labelText;
  final VoidCallback? onTap;
  final Function(String)? onChanged;
  final bool read;
  final bool iconCheck;
  final FocusNode ? myFocusNode;
  final TextInputType textInputType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  @override
  State<QueListTextField> createState() => _QueListTextFieldState();
}


class _QueListTextFieldState extends State<QueListTextField> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: size.width * 0.07,
          vertical: size.width * 0.03
      ),
      child: TextFormField(
          textCapitalization: widget.textCapitalization,
          readOnly: widget.read,
          onTap: widget.onTap,
          keyboardType: widget.textInputType,
          style: TextStyle(fontFamily: AppFont.latoRegular,fontSize: size.width * 0.04,color: AppColors.textFontColor1),
          focusNode: widget.myFocusNode,
          cursorColor: AppColors.textFontColor1,
          controller: widget.controller,
          onChanged: widget.onChanged,
          inputFormatters: widget.inputFormatters,

          decoration: InputDecoration(
            suffixIcon: Icon(widget.icon,color:widget.myFocusNode!.hasFocus
                ? AppColors.textFontColor2
                : AppColors.fontColor ),

            suffixIconColor: AppColors.appFontColor,
            contentPadding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                5.0,
              ),
            ),
            labelText:
            "${widget.labelText}${widget.iconCheck == true ? "*" : ""}",
            labelStyle: TextStyle(
                fontFamily: AppFont.latoRegular,
                fontSize: size.width * 0.04,
                color:
                widget.myFocusNode!.hasFocus || widget.controller!.text.isNotEmpty
                    ?
                AppColors.textFontColor2
                    : AppColors.textFontColor1
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: AppColors.textFontColor2),
              borderRadius: BorderRadius.circular(
                5.0,
              ),
            ),
          )),
    );

  }
}

