import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:payment_gateway/core/helpers/spacing.dart';
import '../../../../../core/theming/style.dart';
import '../order_info_item.dart';
import '../total_price.dart';
import 'card_info_widget.dart';

class ThankYouCard extends StatelessWidget {
  const ThankYouCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        color: const Color(0xFFEDEDED),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 50 + 16, left: 22, right: 22),
        child: Column(
          children: [
            Text(
              'Thank you!',
              textAlign: TextAlign.center,
              style: Styles.font25InterMBlack(),
            ),
            Text(
              'Your transaction was successful',
              textAlign: TextAlign.center,
              style: Styles.font18InterRBlack(),
            ),
            verticalSpace(42),
            const OrderInfoItem(title: 'Date', value: '01/24/2023'),
            verticalSpace(20),
            const OrderInfoItem(title: 'Time', value: '10:15 AM'),
            verticalSpace(20),
            const OrderInfoItem(title: 'To', value: 'Sam Louis'),
            const Divider(height: 60, thickness: 2),
            const TotalPrice(title: 'Total', value: r'$50.97'),
            verticalSpace(30),
            const CardInfoWidget(),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(FontAwesomeIcons.barcode, size: 64),
                Container(
                  width: 113.w,
                  height: 58.h,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(
                        width: 1.50,
                        color: Color(0xFF34A853),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'PAID',
                      textAlign: TextAlign.center,
                      style: Styles.font24InterSBlack().copyWith(
                        color: const Color(0xff34A853),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: ((MediaQuery.sizeOf(context).height * .2 + 20) / 2) - 29,
            ),
          ],
        ),
      ),
    );
  }
}
