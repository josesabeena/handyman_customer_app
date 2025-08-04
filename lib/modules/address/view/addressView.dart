import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/address/controller/addressController.dart';

import '../../../Widget/backIconAppBar.dart';
import '../../../Widget/custom_appBar.dart';
import '../../../Widget/defaultButton.dart';
import '../../../Widget/title_widget.dart';
import '../../../common/constant.dart';
import '../../../theme/colors.dart';
import 'addNewAddress.dart';
import 'addressList.dart';

class DeliveryAddress extends StatelessWidget {
  DeliveryAddress({super.key});

  final controller = Get.put(AddressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: CustomAppBar(title: "Delivery Address", showBackIcon: false),
      body: Column(
        children: [
          Expanded(
            child: GetBuilder<AddressController>(
              builder: (_) {
                if (controller.addressList.isEmpty) {
                  return Center(
                    child: TitleWidget(
                      val: 'No delivery address to display',
                      color: AppColor.textFieldLabelTextColor,
                      fontFamily: AppData.openSansRegular,
                      fontSize: 14,
                      letterSpacing: 0,
                    ),
                  );
                } else {
                  return AddressList(
                    addresses: controller.addressList,
                    onEdit: (context, index) =>
                        _navigateToEditAddress(context, index),
                    onDelete: controller.deleteAddress,
                  );
                }
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: AppColor.whiteColor,
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 35),
        child: DefaultButton(
          text: 'Add New Delivery Address',
          press: () => _navigateToAddAddress(context),
        ),
      ),
    );
  }

  void _navigateToAddAddress(BuildContext context) async {
    Get.to(AddressFormScreen());
    /*  final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddressFormScreen()),
    );
    if (result != null) {
      controller.fetchAddresses();
    } */
  }

  void _navigateToEditAddress(BuildContext context, int index) async {
    /*  final address = controller.addressModel.value!.results!.data![index];
    final result = await Navigator.pushNamed(
      context,
      RoutePath.addEditAddressScreen,
      arguments: AddEditAddressArgument(
        id: address.id!,
        name: address.name!,
        address1: address.address1!,
        address2: address.address2!,
        city: address.city!,
        stateName: address.statename!,
        zipcode: address.zipcode!,
        phone: address.phone!,
        country: address.country!,
        stateCode: address.stateCode!,
      ),
    );
    if (result != null) {
      controller.fetchAddresses();
    } */
  }
}
