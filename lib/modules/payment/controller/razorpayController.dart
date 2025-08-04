import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:handyman_technician_app/modules/home/view/bookingSlot.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../api/api_repository.dart';
import '../../../api/api_url.dart';
import '../../../common/razorpay_service.dart';
import '../../home/view/homeView.dart';

class RazorpayController extends GetxController {
  late RazorpayService razorpayService;
  late APIRepository apiRepository;
  @override
  void onInit() {
    apiRepository = APIRepository.instance;
    razorpayService = RazorpayService(
      onSuccess: handleSuccess,
      onFailure: handleFailure,
      onExternalWallet: handleExternalWallet,
    );
    super.onInit();
    // bookingPreview();
  }

  void startPayment({
    required double amount,
    required String contact,
    required String email,
    required String orderid,
  }) {
    razorpayService.openCheckout(
      apiKey: ApiUrl.razorpaykeyid,
      amount: amount,
      name: 'Handy man App',
      description: '',
      contact: contact,
      email: email,
      orderid: orderid,
    );
  }

  void handleSuccess(PaymentSuccessResponse response) {
    print(
      "PaymentSuccessResponse ===>${response.paymentId},${response.orderId},${response.signature}",
    );
    verifyBooking(response.paymentId, response.orderId, response.signature);
    Get.snackbar(
      "Payment Success",
      "Payment ID: ${response.paymentId}",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    /*  Get.snackbar(
      "Payment Success",
      "Payment ID: ${response.paymentId}",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    ); */
  }

  Future<void> verifyBooking(
    String? paymentId,
    String? orderId,
    String? signature,
  ) async {
    Map postData = {
      "razorpayOrderId": orderId ?? "",
      "razorpayPaymentId": paymentId ?? "",
      "razorpaySignature": signature ?? "",
    };
    print("createbooking ===>${postData['data']}");
    apiRepository.verifyBooking(postData).then((value) async {
      var response = value.responseBody;
      print("verifyBooking ===>${response}");
      Get.offAll(BookingSlotScreen());
    });
  }

  void handleFailure(PaymentFailureResponse response) {
    print("PaymentFailureResponse ===>$response");
    Get.snackbar(
      "Payment Failed",
      "Error: ${response.message}",
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    print("ExternalWalletResponse ===>$response");
    Get.snackbar(
      "External Wallet",
      response.walletName ?? "",
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }

  Future<void> bookingPreview() async {
    Map postData = {
      "eventDate": "2025-07-19T16:00:00Z",
      "providerId": "de9f1707-3c3e-4571-b0d5-bc0c20f957a0",
      "startTime": "2025-07-19T15:00:00Z",
      "endTime": "2025-07-19T16:00:00Z",
      "services": [
        {
          "providerServiceId": "09b2e936-b3e3-48db-a1db-2e3b8783cb08",
          "hours": 2,
        },
        {
          "providerServiceId": "2647a75c-3541-41cb-a9a0-6f6d583123bb",
          "hours": 6,
        },
      ],
    };
    apiRepository.bookingPreview(postData).then((value) async {
      var response = value.responseBody;

      if (response['status'] == "success") {
        // categoryList = response['data']['records'];
        print("bookingPreview ===>${response['data']}");
        update();
      } else {
        // Show error message from API
        Get.snackbar("Login Failed", response['message'] ?? "Unknown error");
      }
    });
  }

  @override
  void onClose() {
    razorpayService.dispose();
    super.onClose();
  }
}
