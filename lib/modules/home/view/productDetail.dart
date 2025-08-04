import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../Widget/defaultButton.dart';
import '../../../Widget/titleWidget.dart';
import '../../../api/api_url.dart';
import '../../../theme/sizeConfig.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    final product = controller.selectedProducts;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      appBar: CustomAppBar(title: "Product Info", showBackIcon: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(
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

            // Price
            Row(
              children: [
                const Icon(Icons.currency_rupee, color: Colors.green),
                Text(
                  product['price'] ?? '0',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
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
            text: "Confirm Booking",
            press: () => controller.createBookingPreview(),
          ),
        ),
      ),
    );
  }
}
