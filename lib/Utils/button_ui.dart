import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';

class ButtonUI extends StatelessWidget {
  final String text;
  final double height;
  final double? width;
  final double radius;
  final double? textSize;
  final Color textColor;
  final GestureTapCallback? onTap;
  final bool isIcon;
  final String image;
  final Color cardBackgroundColor;
  final bool isUpperCase;

  const ButtonUI({
    Key? key,
    required this.text,
    this.width,
    this.height = 30.0,
    this.onTap,
    this.image = "",
    this.radius = 10.0,
    this.textSize,
    this.isIcon = true,
    this.isUpperCase = false,
    required this.textColor,
    required this.cardBackgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardBackgroundColor,
      shadowColor: cardBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
      ),
      elevation: 3.0,
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Container(
          height: height,
          width: width,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          child: InkWell(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Expanded(
                  child: Center(
                    child: Text(
                      isUpperCase ? text.toUpperCase() : text,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: textSize,
                        fontFamily: AppFont.latoRegular,
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                if (isIcon)
                  Container(
                    margin: const EdgeInsets.only(right: 20.0),
                    child: Icon(Icons.arrow_forward_outlined, color: textColor, size: 26.0),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
