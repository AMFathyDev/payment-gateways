import 'package:flutter/material.dart';

import 'order_info_item.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OrderInfoItem(title: 'Order Subtotal', value: '\$42'),
        OrderInfoItem(title: 'Discount', value: '\$0'),
        OrderInfoItem(title: 'Shipping', value: '\$8'),
      ],
    );
  }
}
