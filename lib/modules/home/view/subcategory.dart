import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/Widget/rating_stars.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../api/api_url.dart';
import '../../../common/constant.dart';
import '../../../theme/colors.dart';
import '../../../widget/text_button.dart';
import '../../../widget/title_widget.dart';

class SubcategoryScreen extends StatefulWidget {
  const SubcategoryScreen({super.key});

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Services", showBackIcon: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 24),
          TitleWidget(
            val: '${controller.selectedCategory['name']}',
            fontSize: 14,
            fontFamily: "Poppins-SemiBold",
            color: AppColor.maincolor,
            letterSpacing: 0,
          ),
          const SizedBox(height: 12),
          GetBuilder<HomeController>(
            builder: (_) {
              if (controller.serviceList.isEmpty) {
                return const Center(child: Text("No services available"));
              }

              return ListView.builder(
                itemCount: controller.serviceList.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = controller.serviceList[index];
                  return _ProviderCard(
                    provider: item,
                    onTap: () {
                      controller.selectedSubCategory = item;
                      controller.getProductList(
                        controller.selectedCategory['id'],
                        item['id'],
                      );
                    },
                  );
                },
              );
            },
          ),
        ],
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
                    val: '500',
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
