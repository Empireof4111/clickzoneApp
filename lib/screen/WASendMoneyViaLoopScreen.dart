import 'package:flutter/material.dart';
import 'package:click_zone_app/component/PurchaseButton.dart';

class WASendMoneyViaLoopScreen extends StatefulWidget {
  static String tag = '/WASendMoneyViaLoopScreen';

  const WASendMoneyViaLoopScreen({super.key});

  @override
  WASendMoneyViaLoopScreenState createState() => WASendMoneyViaLoopScreenState();
}

class WASendMoneyViaLoopScreenState extends State<WASendMoneyViaLoopScreen> {
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {}

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PurchaseButton(),
    );
  }
}
