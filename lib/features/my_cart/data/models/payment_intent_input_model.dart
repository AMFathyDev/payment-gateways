class PaymentIntentInputModel {
  final int amount;
  final String currency;

  const PaymentIntentInputModel({required this.amount, required this.currency});

  Map<String, dynamic> toJson() {
    return {
      'amount': amount * 100,
      'currency': currency,
      'payment_method_types[]': 'card',
    };
  }
}
