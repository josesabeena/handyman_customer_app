import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../api/api_provider.dart';
import '../../../api/api_repository.dart';
import '../../../common/strings.dart';
import '../../home/view/homeView.dart';

class AuthenticationController extends GetxController {
  late APIRepository apiRepository;
  FlutterSecureStorage? storages;
  var emailController = "";
  var passwordController = "";
  @override
  void onInit() {
    super.onInit();
    apiRepository = APIRepository.instance;
    storages = FlutterSecureStorage();
  }

  final username = ''.obs;
  final password = ''.obs;

  final isValidUsername = false.obs;
  final isValidPassword = false.obs;
  // final formStatus = FormSubmissionInitial().obs;

  void onUsernameChanged(String value) {
    username.value = value;
    isValidUsername.value = GetUtils.isEmail(value);
  }

  void onPasswordChanged(String value) {
    password.value = value;
    isValidPassword.value = value.length >= 6;
  }

  Future<void> submitLogin() async {
    print("username ==>${username.value}");
    print("password ==>${password.value}");
    if (username.value.isEmpty) {
      Get.snackbar(
        "Login Failed",
        "Invalid email",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (password.value.isEmpty) {
      Get.snackbar(
        "Login Failed",
        "Invalid password",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    Map<String, dynamic> data = {
      "email": username.value,
      "password": password.value,
      "rememberMe": true,
    };

    try {
      final value = await apiRepository.login(data);
      var response = value.responseBody;

      print("login response ===> ${response['status']}");

      if (response['status'] == "success") {
        // Store token and user info in secure storage
        print("object===>${response['data']['accessToken']}");
        bearerToken = response['data']['accessToken'];
        await storages!.write(
          key: CommonString.keyUserToken,
          value: response['data']['accessToken'],
        );
        await storages!.write(
          key: 'userData',
          value: jsonEncode(response['data']['user']),
        );

        // Navigate to HomeScreen
        Get.offAll(const HomeScreen());
      } else {
        // Show error message from API
        Get.snackbar("Login Failed", response['message'] ?? "Unknown error");
      }
    } catch (error) {
      // Hide loader if error occurs
      Get.back();
      print("Login error: $error");
      Get.snackbar("Error", "Something went wrong. Please try again.");
    }
  }
}
