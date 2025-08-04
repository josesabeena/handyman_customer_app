import '../../theme/colors.dart';
import '../../theme/sizeConfig.dart';
import 'package:flutter/material.dart';

class DefaultButton extends StatelessWidget {
  final String text;
  final Function press;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;

  const DefaultButton({
    super.key,
    required this.text,
    required this.press,
    this.backgroundColor = AppColor.maincolor,
    this.textColor = AppColor.whiteColor,
    this.borderRadius = 10,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        press();
      },
      child: Container(
        height: getProportionateScreenHeight(45),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: backgroundColor,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontFamily: "PoppinsMedium",
            ),
          ),
        ),
      ),
    );
  }
}
