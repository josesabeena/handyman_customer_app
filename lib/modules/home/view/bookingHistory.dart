import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../Widget/text_button.dart';
import '../../../Widget/title_widget.dart';
import '../../../route/route_path.dart';
import '../../../theme/colors.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen>
    with SingleTickerProviderStateMixin {
  final controller = Get.put(HomeController());

  @override
  void initState() {
    super.initState();
    // your screen init logic
    print("LoginScreen initState called");
  }

  @override
  Widget build(BuildContext context) {
    final openBookings = controller.bookinghistoryList
        .where((b) => b['assignStatus'] == 'Pending')
        .toList();
    final closedBookings = controller.bookinghistoryList
        .where(
          (b) =>
              b['assignStatus'] == 'Completed' || b['assignStatus'] == 'Closed',
        )
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: "Booking history", showBackIcon: false),
        body: Column(
          children: [
            Container(
              color: Colors.white,
              child: TabBar(
                dividerColor: Colors.transparent,
                labelColor: AppColor.maincolor,
                unselectedLabelColor: AppColor.textFieldLabelTextColor,
                indicatorColor: AppColor.maincolor,
                tabs: const [
                  Tab(text: 'Open'),
                  Tab(text: 'Closed'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _bookingList(openBookings),
                  _bookingList(closedBookings),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingList(List<dynamic> bookings) {
    if (controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (bookings.isEmpty) {
      return const Center(child: Text("No Bookings found"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        final booking = bookings[index];
        return _BookingCard(booking: booking);
      },
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;
  const _BookingCard({required this.booking});

  Color _getBadgeBgColor(String status) {
    switch (status) {
      case 'Pending':
        return AppColor.signupTextColor;
      case 'Completed':
        return AppColor.borderColor;
      default:
        return Colors.grey[200]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd MMM, yyyy');
    final controller = Get.put(HomeController());
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.loginTextColor.withOpacity(0.1),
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
                    child: Image.asset(
                      "assets/images/building.png",
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TitleWidget(
                      val: booking['providerName'] ?? 'Bookings',
                      fontSize: 14,
                      fontFamily: 'Poppins-SemiBold',
                      color: AppColor.textFieldLabelTextColor,
                      letterSpacing: 0,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getBadgeBgColor(booking['assignStatus']),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      booking['assignStatus'],
                      style: const TextStyle(
                        color: AppColor.whiteColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: AppColor.dialogBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TitleWidget(
                      val: 'Booking Details',
                      fontSize: 12,
                      fontFamily: 'Poppins-SemiBold',
                      color: AppColor.textFieldLabelTextColor,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_outlined,
                          size: 18,
                          color: AppColor.maincolor,
                        ),
                        const SizedBox(width: 8),
                        TitleWidget(
                          val: booking['bookingDate'] ?? '-',
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          color: AppColor.textFieldLabelTextColor,
                        ),
                        const SizedBox(width: 20),
                        const Icon(
                          Icons.access_time_filled_rounded,
                          size: 18,
                          color: AppColor.maincolor,
                        ),
                        const SizedBox(width: 8),
                        TitleWidget(
                          val: booking['bookingTime'] ?? '-',
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          color: AppColor.textFieldLabelTextColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 18,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TitleWidget(
                            val: 'Location',
                            fontSize: 12,
                            fontFamily: 'Poppins-Regular',
                            color: AppColor.textFieldLabelTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleWidget(
                    val: 'Booked on: ${booking['bookingDate'] ?? '-'}',
                    fontSize: 12,
                    fontFamily: 'Poppins-Regular',
                    color: AppColor.textFieldLabelTextColor,
                    letterSpacing: 0,
                  ),
                  /*  TextButtonWidget(
                    text: 'Update Status',
                    onPressed: () {
                      controller.updateBookingStatus(booking);
                    },
                  ), */
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
