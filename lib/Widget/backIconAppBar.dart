import '../../theme/colors.dart';
import '../../theme/sizeConfig.dart';
import 'package:flutter/material.dart';

class BackIconAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppBar appBar;
  final String title;
  final Function? backbutton;
  final bool showBackIcon;

  const BackIconAppBar({
    super.key,
    required this.appBar,
    required this.title,
    this.backbutton,
    required this.showBackIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColor.secondarycolor.withOpacity(0.5),
              AppColor.appBarSecondaryColor.withOpacity(0.5),
            ],
          ),
        ),
      ),
      leadingWidth: SizeConfig.screenWidth,
      leading: Container(
        margin: const EdgeInsets.only(left: 5),
        child: Row(
          children: [
            if (showBackIcon)
              GestureDetector(
                onTap: () {
                  if (backbutton != null) {
                    backbutton!();
                  } else {
                    Navigator.pop(context);
                  }
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 3),
                  child: Image.asset(
                    "assets/images/back.png",
                    width: 25,
                    height: 21,
                  ),
                ),
              ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18.0,
                color: Colors.black,
                fontFamily: "PoppinsMedium",
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(appBar.preferredSize.height);
}
