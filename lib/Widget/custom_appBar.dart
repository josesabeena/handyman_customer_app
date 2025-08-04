import 'package:flutter/material.dart';

import '../common/constant.dart';
import '../theme/colors.dart';
import '../theme/sizeConfig.dart';
import 'title_widget.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color backgroundColor;
  final bool showBackIcon;

  const CustomAppBar({
    super.key,
    required this.title,
    this.backgroundColor = AppColor.maincolor,
    required this.showBackIcon, // default to true
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Gradient background
        Container(
          height: preferredSize.height + MediaQuery.of(context).padding.top,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF313131), Color(0xFF111111)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        AppBar(
          backgroundColor: AppColor.maincolor,
          elevation: 0,
          automaticallyImplyLeading: false, // prevent default back button
          leadingWidth: SizeConfig.screenWidth,
          leading: Container(
            margin: const EdgeInsets.only(left: 3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showBackIcon)
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  ),
                TitleWidget(
                  val: title,
                  letterSpacing: 0,
                  fontSize: 20,
                  fontFamily: AppData.poppinsSemiBold,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
