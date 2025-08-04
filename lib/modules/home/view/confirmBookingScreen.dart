import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../Widget/defaultButton.dart';
import '../../../Widget/titleWidget.dart';
import '../../../api/api_url.dart';
import '../../../theme/sizeConfig.dart';

class ConfirmBookingScreen extends StatelessWidget {
  const ConfirmBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    final product = controller.selectedProducts;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      appBar: CustomAppBar( 
        title: "Confirm Booking", showBackIcon: true
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           /*  TitleWidget(
              val: "Category: ${controller.selectedCategory['name']}",
            ),
            const SizedBox(height: 15),
            TitleWidget(
              val: "Service: ${controller.selectedSubCategory['name']}",
            ),
            const SizedBox(height: 15),
            TitleWidget(
              val: "Products: ${controller.selectedProducts['name']}",
            ), */
            const SizedBox(height: 15),
            // Product Image
            /*   Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  "${ApiUrl.imageuaturl}${product['imageUrl']}",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
 */
            // Product Name
            Text(
              product['name'] ?? '',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Product Description
            Text(
              product['description'] ?? 'No description available',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: controller.billSummary.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.currency_rupee,
                        color: Colors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          "${item['key']} : ${item['value']}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // YouTube URL (optional)
            if ((product['youtubeUrl'] ?? '').isNotEmpty)
              Row(
                children: [
                  const Icon(Icons.video_library, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      product['youtubeUrl'],
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            getProportionateScreenWidth(16),
            0,
            getProportionateScreenWidth(16),
            (24) + bottomInset,
          ),
          child: DefaultButton(
            text: "Proceed to Pay",
            press: () => controller.createNewBooking(),
          ),
        ),
      ),
    );
  }
}
