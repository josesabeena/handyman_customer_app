import 'package:flutter/material.dart';
import 'package:handyman_technician_app/theme/colors.dart';

class RatingStars extends StatelessWidget {
  final int rating;
  final int maxRating;
  final Color activeColor;
  final Color inactiveColor;
  final double size;

  const RatingStars({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.activeColor = AppColor.maincolor,
    this.inactiveColor = Colors.grey,
    this.size = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        maxRating,
        (index) => Icon(
          Icons.star,
          color: index < rating ? activeColor : inactiveColor.withOpacity(0.3),
          size: size,
        ),
      ),
    );
  }
}
