import 'package:flutter/material.dart';

import '../../../../core/theming/style.dart';

class TotalPrice extends StatelessWidget {
  final String title, value;
  const TotalPrice({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Styles.font24InterSBlack()),
        Text(value, style: Styles.font24InterSBlack()),
      ],
    );
  }
}
