import 'package:flutter/material.dart';
import '../../../../core/helpers/trans_parent_status_bar.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/my_cart_body.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TransparentStatusBar(
      darkIcons: true,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(title: 'My Cart'),
        body: MyCartBody(),
      ),
    );
  }
}
