import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:payment_gateway/core/networking/api_keys.dart';
import 'package:payment_gateway/features/my_cart/data/models/amount_model.dart';
import 'package:payment_gateway/features/my_cart/data/models/items_model.dart';
import 'package:payment_gateway/features/my_cart/presentation/screens/thank_you_screen.dart';

class PaypalPaymentHandler {
  static Map<String, dynamic> getTransactionsData() {
    final amount = AmountModel(
      total: '205',
      currency: 'USD',
      details: DetailsModel(
        subtotal: '200',
        shipping: '10',
        shippingDiscount: 5,
      ),
    );

    final orders = [
      ItemModel(name: 'Apple', quantity: 10, price: '8', currency: 'USD'),
      ItemModel(name: 'Apple', quantity: 12, price: '10', currency: 'USD'),
    ];

    final itemList = ItemListModel(items: orders);

    return {'amount': amount, 'itemList': itemList};
  }

  static void initiatePaypalPayment(BuildContext context) {
    final transactionsData = getTransactionsData();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) => PaypalCheckoutView(
          sandboxMode: true,
          loadingIndicator: CircularProgressIndicator(
            backgroundColor: Colors.white,
            color: Colors.grey,
          ),
          clientId: ApiKeys.currentId,
          secretKey: ApiKeys.paypalSecretKey,
          transactions: [
            {
              "amount": transactionsData['amount'].toJson(),
              "item_list": transactionsData['itemList'].toJson(),
              "description": "The payment transaction description.",
            },
          ],
          note: "Contact us for any questions on your order.",
          onSuccess: (Map params) async {
            _handlePaymentSuccess(context);
          },
          onError: (error) {
            _handlePaymentError(context);
          },
          onCancel: () {
            _handlePaymentCancel(context);
          },
        ),
      ),
    );
  }

  static void _handlePaymentSuccess(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => ThankYouScreen()),
      (route) => route.settings.name == '/',
    );
  }

  static void _handlePaymentError(BuildContext context) {
    Navigator.pop(context);
  }

  static void _handlePaymentCancel(BuildContext context) {
    Navigator.pop(context);
  }
}
