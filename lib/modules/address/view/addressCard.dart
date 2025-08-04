import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../Widget/title_widget.dart';
import '../../../common/constant.dart';
import '../../../theme/colors.dart';
import '../../../theme/sizeConfig.dart';

class AddressCard extends StatelessWidget {
  final String name;
  final String address1;
  final String address2;
  final String phone;
  final String city;
  final String state;
  final String zipcode;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const AddressCard({
    Key? key,
    required this.name,
    required this.address1,
    required this.address2,
    required this.phone,
    required this.city,
    required this.state,
    required this.zipcode,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.whiteColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColor.borderColor),
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 2.0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row with name and Edit button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TitleWidget(
                    val: "Jose sabeena",
                    letterSpacing: 0,
                    color: AppColor.textFieldLabelTextColor,
                    fontSize: 14,
                    fontFamily: AppData.openSansBold,
                  ),
                ),
                GestureDetector(
                  onTap: onEdit,
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/images/svg/edit.svg',
                        width: getProportionateScreenWidth(15.0),
                        height: getProportionateScreenHeight(15.0),
                      ),
                      const SizedBox(width: 6.0),
                      TitleWidget(
                        val: 'Edit',
                        letterSpacing: 0,
                        color: AppColor.maincolor,
                        fontSize: 13,
                        fontFamily: AppData.openSansMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7.5),

            TitleWidget(
              val: "$address1, $address2, $city,",
              letterSpacing: 0,
              color: AppColor.textFieldLabelTextColor,
              fontSize: 12,
              fontFamily: AppData.openSansRegular,
            ),

            TitleWidget(
              val: "$state, $zipcode.",
              letterSpacing: 0,
              color: AppColor.textFieldLabelTextColor,
              fontSize: 12,
              fontFamily: AppData.openSansRegular,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TitleWidget(
                  val: "$phone.",
                  letterSpacing: 0,
                  color: AppColor.textFieldLabelTextColor,
                  fontSize: 12,
                  fontFamily: AppData.openSansRegular,
                ),
                GestureDetector(
                  onTap: onDelete,
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/images/svg/trash.svg',
                        width: getProportionateScreenWidth(15.0),
                        height: getProportionateScreenHeight(15.0),
                      ),
                      const SizedBox(width: 6.0),
                      TitleWidget(
                        val: 'Delete',
                        letterSpacing: 0,
                        color: AppColor.maincolor,
                        fontSize: 13,
                        fontFamily: AppData.openSansMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
