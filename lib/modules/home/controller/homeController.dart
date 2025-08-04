import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:handyman_technician_app/modules/address/view/addressList.dart';
import 'package:handyman_technician_app/modules/home/view/confirmBookingScreen.dart';
import 'package:handyman_technician_app/modules/home/view/homeView.dart';
import 'package:handyman_technician_app/modules/home/view/productList.dart';
import 'package:handyman_technician_app/modules/home/view/subcategory.dart';
import 'package:intl/intl.dart';
import '../../../api/api_provider.dart';
import '../../../api/api_repository.dart';
import '../../../common/strings.dart';
import '../../address/controller/addressController.dart';
import '../../payment/controller/razorpayController.dart';

class HomeController extends GetxController {
  final APIRepository apiRepository = APIRepository.instance;
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  // Reactive list for categories
  List<dynamic> categoryList = [];
  List<dynamic> bookinghistoryList = [];
  List<dynamic> bookingAssignedList = [];
  var serviceList = [].obs;
  var productList = [].obs;
  var selectedCategory = {}; // At the top of your controller
  var selectedSubCategory = {};
  bool isLoading = false;
  var selectedProducts = {};
  final formKey = GlobalKey<FormState>();
  var billSummary = [];
  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  var razorpayOrderId = '';

  late AddressController addressController;

  @override
  void onInit() {
    super.onInit();
    // Optional: Automatically load on init
    getCategoryList();
    getBookingHistoryList();
    // getBookingAssignedList();
    Get.put(RazorpayController());
    Get.put(AddressController());
    addressController = Get.find<AddressController>();
    print("Address ID: ${addressController.addressList}");
  }

  Future<void> getCategoryList() async {
    try {
      final result = await apiRepository.getCategory();
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        categoryList = records;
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

  Future<void> getServiceListByCategory(String categoryId) async {
    print("Fetching services for categoryId => $categoryId");
    try {
      final result = await apiRepository.getServiceListByCategory(categoryId);
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        serviceList.assignAll(records); // Make sure `serviceList` is RxList
        print("Service List => $records");
        Get.to(SubcategoryScreen());
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to fetch services",
        );
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> getProductList(String categoryId, String subCategoryId) async {
    print(
      "Fetching products for category: $categoryId and subcategory: $subCategoryId",
    );

    try {
      final result = await apiRepository.getProductListbyId(
        categoryId,
        subCategoryId,
      );
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        productList.assignAll(records);
        print("Fetched products: $records");
        Get.to(ProductListScreen());
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to fetch products",
        );
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> createBookingPreview() async {
    try {
      Map postData = {"productId": selectedProducts['id']};
      final result = await apiRepository.bookingPreview(postData);
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data'];
        print("createBookingPreview object records =>$records");
        // var bookingPreviewData = records;
        billSummary = records['billsSummary'];
        print("billSummary $billSummary");
        Get.to(ConfirmBookingScreen());
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to fetch products",
        );
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> createNewBooking() async {
    try {
      Map postData = {
        "productId": selectedProducts['id'],
        "addressId": addressController.addressList[0]['id'],
      };
      final result = await apiRepository.createBooking(postData);
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        print(
          "createNewBooking ===>${razorpayOrderId = response['data']['id']}",
        );

        Get.find<RazorpayController>().startPayment(
          amount: (response['data']['amount'] as num).toDouble(),
          contact: "9876543210",
          email: "jose@example.com",
          orderid: response['data']['id'], // Example order ID
        );

        update();
      } else {
        print(" response['message'] ===>${response['message']}");
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to fetch products",
        );
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> slotBooking() async {
    try {
      if (formKey.currentState?.validate() ?? false) {
        DateTime parsedDate = DateFormat(
          "dd MMM, yyyy",
        ).parse(dateController.text);
        String formattedDate = DateFormat("yyyy-MM-dd").format(parsedDate);
        Map postData = {
          "razorpayOrderId": razorpayOrderId, //"order_R0p0U997Mir7QO",
          "bookingDate": formattedDate,
          "bookingTime": timeController.text,
        };
        print("book slot PostData==>$postData");

        final result = await apiRepository.createSlotBooking(postData);
        final response = result.responseBody;

        if (response['status'] == 'success') {
          final records = response['data']['records'];
          print("slotBooking ===>${response['data']}");
          Get.offAll(HomeScreen());
        } else {
          print(" response['message'] ===>${response['message']}");
          Get.snackbar(
            "Error",
            response['message'] ?? "Failed to fetch products",
          );
        }
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> getBookingHistoryList() async {
    try {
      isLoading = true;
      final result = await apiRepository.getBookingHistory();
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        bookinghistoryList = records;
        isLoading = false;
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

  Future<void> getBookingAssignedList() async {
    try {
      isLoading = true;
      final result = await apiRepository.getBookingAssignedHistory();
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        bookingAssignedList = records;
        isLoading = false;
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

  Future<void> updateBookingStatus(booking) async {
    try {
      Map<String, dynamic> postData = {"bookingId": booking['id']};
      final result = await apiRepository.updateBookingStatus(postData);
      final response = result.responseBody;

      if (response['status'] == 'success') {
        final records = response['data']['records'];
        bookingAssignedList = records;
        isLoading = false;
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
}

/* 

 
 */
