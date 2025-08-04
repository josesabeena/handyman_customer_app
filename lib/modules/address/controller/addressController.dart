import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/address/view/addNewAddress.dart';

import '../../../api/api_repository.dart';
import '../view/addressView.dart';

class AddressController extends GetxController {
  final APIRepository apiRepository = APIRepository.instance;
  var isLoading;

  List<dynamic> addressList = [];
  final formKey = GlobalKey<FormState>();

  String name = "";
  String id = "";
  String address1 = "";
  String address2 = "";
  String country = "";
  String stateName = "";
  String city = "";
  String stateCode = "";
  String zipcode = "";
  String phone = "";

  // Simulate dropdown data
  List<String> countries = ["India", "UK", "USA"];
  List<String> states = ["Tamilnadu", "Kerala"];
  List<String> cities = ["Chennai", "Trichy"];
  List<String> zipcodes = ["600008", "6000098"];
  @override
  void onInit() {
    super.onInit();
    // Optional: Automatically load on init
    getAddressList();
  }

  void updateName(String val) {
    name = val;
    update();
  }

  void updateAddress1(String val) {
    address1 = val;
    update();
  }

  void updateAddress2(String val) {
    address2 = val;
    update();
  }

  void updateCountry(String? val) {
    country = val ?? "";
    stateName = "";
    city = "";
    zipcode = "";
    update();
  }

  void updateState(String? val) {
    stateName = val ?? "";
    city = "";
    zipcode = "";
    update();
  }

  void updateCity(String? val) {
    city = val ?? "";
    zipcode = "";
    update();
  }

  void updateZipcode(String? val) {
    zipcode = val ?? "";
    update();
  }

  void updatePhone(String val) {
    phone = val;
    update();
  }

  Future<void> submitForm() async {
    if (formKey.currentState!.validate()) {
      Get.snackbar("Success", "Form submitted successfully!");

      try {
        Map postData = {
          "address1": address1,
          "address2": address1,
          "state": stateName,
          "city": city,
          "zipcode": zipcode,
        };
        final result = await apiRepository.createAddress(postData);
        final response = result.responseBody;

        if (response['status'] == 'success') {
          final records = response['data']['records'];
          print("createNewBooking ===>${response['data']}");
          Get.snackbar("Success", response['message']);
          Get.off(DeliveryAddress());
          getAddressList();
          update();
        } else {
          print(" response['message'] ===>${response['message']}");
          Get.snackbar(
            "Error",
            response['message'] ?? "Failed to fetch address",
          );
        }
      } catch (e) {
        Get.snackbar("Exception", "Something went wrong: $e");
      }
    }
  }

  Future<void> getAddressList() async {
    try {
      final result = await apiRepository.getAddressList();
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        addressList = records;
        print("addressList $addressList");
        update(); // notifies GetBuilder
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to fetch categories",
        );
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  deleteAddress(String p1) {}
}
