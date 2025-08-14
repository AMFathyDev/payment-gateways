import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:payment_gateway/core/theming/colors.dart';

class CustomCheckIcon extends StatelessWidget {
  const CustomCheckIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 50.r,
      backgroundColor: ColorsManager.lightGray,
      child: CircleAvatar(
        radius: 40.r,
        backgroundColor: ColorsManager.malachite,
        child: Icon(Icons.check, size: 50.h, color: Colors.white),
      ),
    );
  }
}
