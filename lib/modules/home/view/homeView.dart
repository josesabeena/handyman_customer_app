import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/Widget/custom_appBar.dart';
import 'package:handyman_technician_app/modules/address/controller/addressController.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';
import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/dashBoardIcons.dart';
import '../../../Widget/testimonials_section.dart';
import '../../../Widget/titleWidget.dart';
import '../../../api/api_url.dart';
import '../../../theme/colors.dart';
import '../../address/view/addressView.dart';
import 'bookingAssigned.dart';
import 'bookingHistory.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = Get.put(HomeController());
  final addresscontroller = Get.put(AddressController());
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeTabScreen(),
    const BookingHistoryScreen(),
    DeliveryAddress(),
    const Center(child: Text("Profile")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex != 0) {
          setState(() => _selectedIndex = 0);
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: AppColor.maincolor,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: "Bookings"),
            BottomNavigationBarItem(
              icon: Icon(Icons.photo_library),
              label: "Address",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.maincolor,
        title: const Text(
          'Home',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontFamily: 'PoppinsMedium', // directly used
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TitleWidget(val: "Categories"),
            const SizedBox(height: 12),
            Expanded(
              child: GetBuilder<HomeController>(
                builder: (controller) {
                  if (controller.categoryList.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.75,
                    children: controller.categoryList.map<Widget>((item) {
                      return DashBoardIcons(
                        image: "${ApiUrl.imageuaturl}${item['imageUrl']}",
                        textName: item["name"],
                        onClick: () {
                          print("${ApiUrl.imageuaturl}${item['imageUrl']}");
                          controller.selectedCategory = item;
                          controller.getServiceListByCategory(item['id']);
                        },
                      );
                    }).toList(),
                  );
                },
              ),
            ),
            TestimonialsSection(),
          ],
        ),
      ),
    );
  }
}

/* import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/dashBoardIcons.dart';
import '../../../Widget/titleWidget.dart';
import '../../../api/api_url.dart';
import '../../../route/route_path.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final controller = Get.put(HomeController());

  var selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackIconAppBar(appBar: AppBar(), title: "Home"),
      body: Container(
        margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TitleWidget(val: "Categories"),
            const SizedBox(height: 12),
            Obx(() {
              return Wrap(
                spacing: 23, // space between items horizontally
                runSpacing: 20, // space between rows vertically
                children: controller.categoryList.map<Widget>((item) {
                  var media = item['imageUrl'];
                  return DashBoardIcons(
                    image: "${ApiUrl.imageuaturl}$media",
                    textName: item["name"],
                    onClick: () {
                      setState(() {
                        controller.selectedCategory = item;
                        controller.getServiceListByCategory(item['id']);
                      });
                    },
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }
}
 */
