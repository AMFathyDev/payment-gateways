import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/theming/colors.dart';

class PaymentMethodItem extends StatefulWidget {
  final bool isActive;
  final String image;
  PaymentMethodItem({super.key, required this.isActive, required this.image});

  @override
  State<PaymentMethodItem> createState() => _PaymentMethodItemState();
}

class _PaymentMethodItemState extends State<PaymentMethodItem> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 400),
      width: 103.w,
      height: 62.h,
      decoration: BoxDecoration(
        color: widget.isActive ? ColorsManager.malachite : Colors.grey,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          width: 1.5,
          color: widget.isActive ? ColorsManager.malachite : Colors.grey,
        ),
        boxShadow: [
          BoxShadow(
            color: widget.isActive ? Colors.black45 : Colors.white,
            spreadRadius: 0,
            blurRadius: 2,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: SvgPicture.asset(widget.image),
      ),
    );
  }
}
