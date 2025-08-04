import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../common/constant.dart';
import '../theme/colors.dart';
import 'title_widget.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return SizedBox(
      width: double.infinity,
      height: (160),
      child: Stack(
        children: [
          // SVG background
          SvgPicture.asset(
            AppData.authHeaderSvg,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),

          // Light gradient overlay at the top for visibility
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  Colors.black12, // Top darker to highlight status bar
                  Colors.transparent, // Bottom fades
                ],
              ),
            ),
          ),

          // Title + subtitle + top padding
          Padding(
            padding: EdgeInsets.only(
              top: statusBarHeight + (30),
              left: 16,
              right: 16,
              bottom: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleWidget(
                  val: title,
                  letterSpacing: 0,
                  fontFamily: AppData.poppinsSemiBold,
                  color: AppColor.whiteColor,
                  fontSize: 20,
                ),

                SizedBox(height: (4)),

                TitleWidget(
                  val: subtitle,
                  letterSpacing: 0,
                  fontFamily: AppData.poppinsRegular,
                  color: AppColor.whiteColor,
                  fontSize: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
