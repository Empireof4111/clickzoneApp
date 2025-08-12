import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WAConstants.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class PurchaseButton extends StatelessWidget {
  const PurchaseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: AppButton(
          text: "Rabbit International Company Code it",
          color: WAPrimaryColor,
          textStyle: boldTextStyle(color: Colors.white),
          shapeBorder: RoundedRectangleBorder(borderRadius: radius(10)),
          onTap: () {
            launchUrl("https://clickzoneapp.com/purchase");
          },
        ).center(),
      ),
    );
  }
}
