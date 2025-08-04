import '../../theme/colors.dart';
import 'package:flutter/material.dart';

class TitleWidget extends StatelessWidget {
  final String val;
  const TitleWidget({super.key, required this.val});

  @override
  Widget build(BuildContext context) {
    return Text(
      val,
      style: TextStyle(
        color: AppColor.loginTextColor,
        fontSize: 14,
        fontFamily: "PoppinsMedium",
      ),
      textAlign: TextAlign.start,
    );
  }
}
