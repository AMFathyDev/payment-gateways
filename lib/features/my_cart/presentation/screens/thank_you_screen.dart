import 'package:flutter/material.dart';

import '../widgets/custom_app_bar.dart';
import '../widgets/thank_you/thank_you_body.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Transform.translate(
        offset: const Offset(0, -16),
        child: const ThankYouBody(),
      ),
    );
  }
}
