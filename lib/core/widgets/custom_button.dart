import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theming/colors.dart';
import '../theming/style.dart';

class CustomButton extends StatelessWidget {
  final double? width, height;
  final String title;
  final Color? backgroundColor;
  final VoidCallback onTap;
  final bool isLoading;

  const CustomButton({
    super.key,
    this.width,
    this.height,
    required this.title,
    this.backgroundColor,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 73.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: backgroundColor ?? ColorsManager.malachite,
        ),
        child: Center(
          child: isLoading
              ? CircularProgressIndicator(
                  backgroundColor: Colors.white,
                  color: Colors.grey,
                )
              : Text(
                  title,
                  style: Styles.font25InterMBlack().copyWith(fontSize: 22.sp),
                ),
        ),
      ),
    );
  }
}
