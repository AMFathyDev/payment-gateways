import 'package:eitherx/src/either.dart';
import 'package:payment_gateway/core/networking/errors/failures.dart';
import 'package:payment_gateway/features/my_cart/data/models/payment_intent_input_model.dart';
import 'package:payment_gateway/features/my_cart/data/repos/checkout_repo.dart';

import '../../../../core/networking/stripe_service.dart';

class CheckoutRepoImpl extends CheckoutRepo {
  final StripeService stripeService = StripeService();

  @override
  Future<Either<Failure, void>> makePayment({
    required PaymentIntentInputModel paymentIntentInputModel,
  }) async {
    try {
      await stripeService.makePayment(
        paymentIntentInputModel: paymentIntentInputModel,
      );
      return right(null);
    } catch (e) {
      return left(SeverFailure(errMessage: e.toString()));
    }
  }
}
