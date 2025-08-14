import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_gateway/core/widgets/custom_button.dart';
import 'package:payment_gateway/features/my_cart/data/models/payment_intent_input_model.dart';
import 'package:payment_gateway/features/my_cart/logic/payment_cubit.dart';
import 'payment_state_handler.dart';
import 'paypal_payment_handler.dart';

class CustomButtonBlocConsumer extends StatelessWidget {
  const CustomButtonBlocConsumer({super.key, required this.isPaypal});

  final bool isPaypal;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentCubit, PaymentState>(
      listener: PaymentStateHandler.handleState,
      builder: (context, state) {
        return CustomButton(
          isLoading: state is PaymentLoading,
          title: 'Continue',
          height: 50,
          onTap: () => _handlePayment(context),
        );
      },
    );
  }

  void _handlePayment(BuildContext context) {
    if (isPaypal) {
      PaypalPaymentHandler.initiatePaypalPayment(context);
    } else {
      _processStripePayment(context);
    }
  }

  void _processStripePayment(BuildContext context) {
    final paymentIntentInputModel = PaymentIntentInputModel(
      amount: 50,
      currency: 'USD',
    );

    BlocProvider.of<PaymentCubit>(
      context,
    ).makePayment(paymentIntentInputModel: paymentIntentInputModel);
  }
}
