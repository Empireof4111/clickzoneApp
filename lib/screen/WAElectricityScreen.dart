import 'package:flutter/material.dart';

class WAElectricityScreen extends StatefulWidget {
  static String tag = '/WAElectricityScreen';
  const WAElectricityScreen({super.key});

  @override
  State<WAElectricityScreen> createState() => _WAElectricityScreenState();
}

class _WAElectricityScreenState extends State<WAElectricityScreen> {
  
  TextEditingController amountController = TextEditingController(text: "\u002450");
  TextEditingController iucNumber = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController amount = TextEditingController();

 FocusNode cardFocusNode = FocusNode();
  FocusNode pinFocusNode = FocusNode();

  
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}