import 'package:flutter/material.dart';
import 'package:payment_gateway/features/my_cart/presentation/widgets/custom_button_bloc_consumer.dart';
import 'package:payment_gateway/features/my_cart/presentation/widgets/payment_methods_list_view.dart';

class PaymentMethodsBottomSheet extends StatefulWidget {
  const PaymentMethodsBottomSheet({super.key});

  @override
  State<PaymentMethodsBottomSheet> createState() =>
      _PaymentMethodsBottomSheetState();
}

class _PaymentMethodsBottomSheetState extends State<PaymentMethodsBottomSheet> {
  bool isPaypal = false;
  updatePaymentMethod({required int index}) {
    if (index == 0) {
      isPaypal = false;
    } else {
      isPaypal = true;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 15),
            PaymentMethodsListView(updatePaymentMethod: updatePaymentMethod),
            SizedBox(height: 35),
            CustomButtonBlocConsumer(isPaypal: isPaypal),
            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
