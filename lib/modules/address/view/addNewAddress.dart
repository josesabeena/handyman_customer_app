import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/theme/colors.dart';

import '../../../Widget/defaultButton.dart';
import '../controller/addressController.dart';

class AddressFormScreen extends StatelessWidget {
  final bool isEdit;

  const AddressFormScreen({super.key, this.isEdit = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddressController>(
      init: AddressController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColor.whiteColor,
          appBar: AppBar(title: Text(isEdit ? 'Edit Address' : 'Add Address')),
          body: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextFormField(
                    initialValue: controller.address1,
                    decoration: const InputDecoration(labelText: "Address 1"),
                    onChanged: controller.updateAddress1,
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: controller.address2,
                    decoration: const InputDecoration(labelText: "Address 2"),
                    onChanged: controller.updateAddress2,
                  ),

                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: controller.stateName.isEmpty
                        ? null
                        : controller.stateName,
                    decoration: const InputDecoration(labelText: "State"),
                    items: controller.states
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: controller.updateState,
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: controller.city.isEmpty ? null : controller.city,
                    decoration: const InputDecoration(labelText: "City"),
                    items: controller.cities
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: controller.updateCity,
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: controller.zipcode.isEmpty
                        ? null
                        : controller.zipcode,
                    decoration: const InputDecoration(labelText: "Zip Code"),
                    items: controller.zipcodes
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: controller.updateZipcode,
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 24),
                  DefaultButton(
                    text: 'Submit',
                    press: () => controller.submitForm(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
