import '../../theme/colors.dart';
import 'package:flutter/material.dart';

class CustomRadioButton extends StatelessWidget {
  final bool value;

  const CustomRadioButton({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: 20,
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/radio_circle.png"),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: value ? AppColor.maincolor : AppColor.whiteColor,
        ),
      ),
    );
  }
}
