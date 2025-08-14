import 'package:eitherx/eitherx.dart';
import 'package:flutter/cupertino.dart';
import '../../../../core/networking/errors/failures.dart';
import '../models/payment_intent_input_model.dart';

abstract class CheckoutRepo {
  Future<Either<Failure, void>> makePayment({
    required PaymentIntentInputModel paymentIntentInputModel,
  });
}
