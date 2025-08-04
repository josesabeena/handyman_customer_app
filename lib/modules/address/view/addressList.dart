import 'package:flutter/material.dart';
import '../../../Widget/title_widget.dart';
import '../../../common/constant.dart';
import '../../../theme/colors.dart';
import 'addressCard.dart';

class AddressList extends StatelessWidget {
  final List<dynamic> addresses;
  final Function(BuildContext, int) onEdit;
  final Function(String) onDelete;

  const AddressList({
    super.key,
    required this.addresses,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 16),
            itemCount: addresses.length,
            itemBuilder: (context, index) {
              final address = addresses[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: AddressCard(
                  name: address['name'] ?? '',
                  address1: address['address1'] ?? '',
                  address2: address['address2'] ?? '',
                  city: address['city'] ?? '',
                  state: address['statename'] ?? '',
                  zipcode: address['zipcode'] ?? '',
                  phone: address['phone'] ?? '',
                  onEdit: () => onEdit(context, index),
                  onDelete: () => onDelete(address['id']),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
