import 'package:flutter/material.dart';
import '../../../../core/theming/style.dart';

class OrderInfoItem extends StatelessWidget {
  final String title, value;

  const OrderInfoItem({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Styles.font18InterRBlack()),
        Text(value, style: Styles.font18InterRBlack()),
      ],
    );
  }
}
