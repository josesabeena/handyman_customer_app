import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/razorpayController.dart';

class PaymentScreen extends StatelessWidget {
  PaymentScreen({super.key});
  final RazorpayController controller = Get.put(RazorpayController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pay Now')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            controller.startPayment(
              amount: 250.0,
              contact: "9876543210",
              email: "jose@example.com",
              orderid: "order_QuxaT7E0aCczAR", // Example order ID
            );
          },
          child: const Text("Pay ₹250"),
        ),
      ),
    );
  }
}
