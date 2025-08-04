import '../../theme/colors.dart';
import '../../theme/sizeConfig.dart';
import 'package:flutter/material.dart';

class DashBoardIcons extends StatelessWidget {
  final String textName;
  final String image;
  final Function onClick;
  const DashBoardIcons({
    super.key,
    required this.image,
    required this.textName,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onClick();
      },
      child: Column(
        children: [
          Container(
            width: getProportionateScreenWidth(55),
            height: getProportionateScreenHeight(55),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColor.borderColor, width: 1),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColor.secondarycolor,
                  AppColor.appBarSecondaryColor,
                ],
              ),
            ),
            child: Container(
              padding: EdgeInsets.all(13),
              child: Image.network(image, fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: 5),
          Text(
            textName,
            style: TextStyle(
              color: AppColor.loginTextColor,
              fontSize: 11,
              fontFamily: "PoppinsRegular",
            ),
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }
}
