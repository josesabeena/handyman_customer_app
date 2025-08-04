import '../../theme/colors.dart';
import 'package:flutter/material.dart';

class DefaultDropDown extends StatelessWidget {
  final String hint;
  final String label;
  final Function onChange;
  final List<dynamic> listValues;

  const DefaultDropDown({
    super.key,
    required this.hint,
    required this.label,
    required this.onChange,
    required this.listValues,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(),
      child: DropdownButtonFormField(
        icon: Icon(Icons.keyboard_arrow_down_rounded),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 0.0,
            horizontal: 10.0,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelText: label,
          labelStyle: TextStyle(
            color: AppColor.textFieldLabelTextColor,
            fontSize: 14,
            fontFamily: "PoppinsMedium",
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.secondarycolor),
            borderRadius: BorderRadius.circular(10.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.secondarycolor),
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        hint: Text(
          hint.toString(),
          style: TextStyle(
            color: AppColor.textFieldHintTextColor,
            fontSize: 12,
            fontFamily: "PoppinsRegular",
          ),
        ),
        onChanged: (value) {
          // widget.press(value);
        },
        validator: (value) {
          if (value == hint) {
            return 'This field is required ';
          }
          return null;
        },
        items: listValues.map((e) {
          return DropdownMenuItem(
            value: e.name,
            child: Container(
              margin: EdgeInsets.all(0.0),
              child: Text(e.name!, style: TextStyle(fontSize: 15)),
            ),
          );
        }).toList(),
      ),
    );
  }
}
