import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../api/api_provider.dart';
import '../common/strings.dart';
import '../modules/auth/view/loginView.dart';
import '../modules/home/view/bookingSlot.dart';
import '../modules/home/view/homeView.dart';
import '../route/route_path.dart';
import '../theme/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _navigateFromSplash();
  }

  Future<void> _navigateFromSplash() async {
    await Future.delayed(const Duration(seconds: 3));

    String? token = await _storage.read(key: CommonString.keyUserToken);
    bearerToken = token ?? '';
    print("object===>$token");
    if (token != null && token.isNotEmpty) {
      // Token exists, navigate to home screen
      Get.offAll(HomeScreen());
      // Get.off(BookingSlotScreen());
    } else {
      // No token, navigate to login screen
      Get.offAll(LoginScreen());
      // Get.off(BookingSlotScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColor.loginpageGradientColor1.withOpacity(0.01),
      ),
      child: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColor.SplashScreenColor, AppColor.whiteColor],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(child: Image.asset("assets/images/logo.png")),
          ),
        ),
      ),
    );
  }
}
