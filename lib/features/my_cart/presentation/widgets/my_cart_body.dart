import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:payment_gateway/features/my_cart/data/repos/checkout_repo.dart';
import 'package:payment_gateway/features/my_cart/data/repos/checkout_repo_impl.dart';
import 'package:payment_gateway/features/my_cart/logic/payment_cubit.dart';
import 'package:payment_gateway/features/my_cart/presentation/widgets/payment_methods_bottom_sheet.dart';
import 'package:payment_gateway/features/my_cart/presentation/widgets/total_price.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/widgets/custom_button.dart';
import 'order_summary.dart';

class MyCartBody extends StatelessWidget {
  const MyCartBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            verticalSpace(15),
            Expanded(child: Image.asset('assets/images/Group 6.png')),
            verticalSpace(25),
            OrderSummary(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
              child: Divider(),
            ),
            TotalPrice(title: 'Total', value: '\$50'),
            verticalSpace(15),
            CustomButton(
              title: 'Complete Payment',
              onTap: () {
                showModalBottomSheet(
                  backgroundColor: Colors.white,
                  context: context,
                  builder: (context) => BlocProvider(
                    create: (context) => PaymentCubit(CheckoutRepoImpl()),
                    child: PaymentMethodsBottomSheet(),
                  ),
                );
              },
            ),
            verticalSpace(15),
          ],
        ),
      ),
    );
  }
}
