import '../../theme/colors.dart';
import '../../theme/sizeConfig.dart';
// import '../../view/authScreen/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StepProgressIndicator extends StatelessWidget {
  final int position;

  const StepProgressIndicator({super.key, required this.position});

  @override
  Widget build(BuildContext context) {
    // final SignupController controller = Get.find<SignupController>();

    return Obx(() {
      int activePage = 1;
      //controller.activePage.value;
      bool isFirst = activePage - 1 == 0;

      double width =
          ((SizeConfig.screenWidth * 0.85 / position) *
              (isFirst ? 0 : activePage - 1)) -
          (isFirst ? 0 : 10);

      return Stack(
        children: [
          Container(
            width: SizeConfig.screenWidth * 0.85,
            height: 10,
            decoration: BoxDecoration(color: AppColor.emptyProgressLoader),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 800),
            width: width,
            height: 10,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColor.maincolor,
                  AppColor.stepProgressgGradientColor,
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
