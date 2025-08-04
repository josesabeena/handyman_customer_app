import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/home/controller/homeController.dart';
import 'package:intl/intl.dart';
import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../Widget/defaultButton.dart';
import '../../../theme/colors.dart';
import '../../../theme/sizeConfig.dart';

class BookingSlotScreen extends StatefulWidget {
  const BookingSlotScreen({super.key});

  @override
  State<BookingSlotScreen> createState() => _BookingSlotScreenState();
}

class _BookingSlotScreenState extends State<BookingSlotScreen> {
  // final controller = Get.put(BookingController());

  final controller = Get.find<HomeController>();
  // Controllers

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    controller.dateController.dispose();
    controller.timeController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        controller.dateController.text = DateFormat(
          'dd MMM, yyyy',
        ).format(picked);
      });
    }
  }

  Future<void> pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        controller.timeController.text = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      appBar: CustomAppBar(title: "Slot booking", showBackIcon: false),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(16),
            vertical: (20),
          ),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ShootDetailsSection(
                  dateController: controller.dateController,
                  timeController: controller.timeController,
                  pickDate: pickDate,
                  pickTime: pickTime,
                ),
              ],
            ),
          ),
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
            text: "Book Slot",
            press: controller.slotBooking,
          ),
        ),
      ),
    );
  }
}

class _ShootDetailsSection extends StatelessWidget {
  final TextEditingController dateController;
  final TextEditingController timeController;
  final VoidCallback pickDate;
  final VoidCallback pickTime;
  const _ShootDetailsSection({
    required this.dateController,
    required this.timeController,
    required this.pickDate,
    required this.pickTime,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Slot Details',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Spacer(),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.black54,
            ),
          ],
        ),
        SizedBox(height: (18)),
        Row(
          children: [
            // Shoot Date
            Expanded(
              child: GestureDetector(
                onTap: pickDate,
                child: AbsorbPointer(
                  child: TextFormField(
                    controller: dateController,
                    readOnly: true,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Select date' : null,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0.0,
                        horizontal: 10.0,
                      ),
                      fillColor: Colors.white,
                      hintText: 'Date',
                      labelText: 'Booking Date',
                      labelStyle: TextStyle(
                        color: AppColor.textFieldLabelTextColor,
                        fontSize: 14,
                        fontFamily: "PoppinsMedium",
                      ),
                      hintStyle: TextStyle(
                        color: AppColor.textFieldHintTextColor,
                        fontSize: 12,
                        fontFamily: "PoppinsRegular",
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      suffixIcon: const Icon(
                        Icons.calendar_today,
                        color: AppColor.textFieldHintTextColor,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: getProportionateScreenWidth(12)),
            // Shoot Timing
            Expanded(
              child: GestureDetector(
                onTap: pickTime,
                child: AbsorbPointer(
                  child: TextFormField(
                    controller: timeController,
                    readOnly: true,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Select time' : null,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0.0,
                        horizontal: 10.0,
                      ),
                      fillColor: Colors.white,
                      hintText: 'Time',
                      labelText: 'Booking Timing',
                      labelStyle: TextStyle(
                        color: AppColor.textFieldLabelTextColor,
                        fontSize: 14,
                        fontFamily: "PoppinsMedium",
                      ),
                      hintStyle: TextStyle(
                        color: AppColor.textFieldHintTextColor,
                        fontSize: 12,
                        fontFamily: "PoppinsRegular",
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.textFieldHintTextColor,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      suffixIcon: const Icon(
                        Icons.access_time,
                        color: AppColor.textFieldHintTextColor,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
