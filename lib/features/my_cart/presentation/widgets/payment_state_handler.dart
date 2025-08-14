import 'package:flutter/material.dart';
import 'package:payment_gateway/features/my_cart/logic/payment_cubit.dart';
import 'package:payment_gateway/features/my_cart/presentation/screens/thank_you_screen.dart';

class PaymentStateHandler {
  static void handleState(BuildContext context, PaymentState state) {
    if (state is PaymentSuccess) {
      _navigateToThankYouScreen(context);
    }

    if (state is PaymentFailure) {
      _showErrorSnackBar(context, state.errMessage);
    }
  }

  static void _navigateToThankYouScreen(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => ThankYouScreen()),
    );
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    Navigator.of(context).pop();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
