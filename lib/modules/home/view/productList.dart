import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../Widget/dashBoardIcons.dart';
import '../../../Widget/rating_stars.dart';
import '../../../Widget/text_button.dart';
import '../../../Widget/title_widget.dart';
import '../../../api/api_url.dart';
import '../../../common/constant.dart';
import '../../../route/route_path.dart';
import '../../../theme/colors.dart';
import 'productDetail.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen>
    with SingleTickerProviderStateMixin {
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Products", showBackIcon: true),
      body: Container(
        margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GetBuilder<HomeController>(
              builder: (_) {
                if (controller.productList.isEmpty) {
                  return const Center(child: Text("No products  available"));
                }

                return ListView.builder(
                  itemCount: controller.productList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = controller.productList[index];
                    return _ProviderCard(
                      provider: item,
                      onTap: () {
                        controller.selectedProducts = item;
                        Get.to(ProductDetailScreen());
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final Map<String, dynamic> service;
  final VoidCallback onTap;
  const _ServiceCard({required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.loginTextColor.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  "${ApiUrl.imageuaturl}${service['imageUrl']}",
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TitleWidget(
                  val: service['name'] ?? 'Service',
                  fontSize: 14,
                  fontFamily: "Poppins-SemiBold",
                  color: AppColor.textFieldLabelTextColor,
                  letterSpacing: 0,
                ),
              ),
              TextButtonWidget(
                text: 'View',
                onPressed: onTap,
                textColor: AppColor.maincolor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  final Map<String, dynamic> provider;
  final VoidCallback onTap;
  const _ProviderCard({required this.provider, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.maincolor.withOpacity(0.1),
              blurRadius: 30,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.network(
                      "${ApiUrl.imageuaturl}${provider['imageUrl']}",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: TitleWidget(
                      val: provider['name'],
                      fontSize: 14,
                      fontFamily: AppData.poppinsSemiBold,
                      color: AppColor.loginTextColor,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              RatingStars(rating: 5, size: 22),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleWidget(
                    val: '800',
                    fontSize: 18,
                    letterSpacing: 0,
                    fontFamily: AppData.poppinsSemiBold,
                    color: AppColor.loginTextColor,
                  ),
                  TextButtonWidget(
                    text: 'View',
                    onPressed: onTap,
                    textColor: AppColor.maincolor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
