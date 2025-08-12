import 'package:click_zone_app/screen/WAVerificationScreen.dart';
import 'package:click_zone_app/services/authServices.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../utils/WAColors.dart';

class WAForgotPasswordSecreen extends StatefulWidget {
  static String tag = '/WAForgotPasswordSecreen';
  const WAForgotPasswordSecreen({super.key});

  @override
  State<WAForgotPasswordSecreen> createState() => _WAForgotPasswordSecreenState();
}

class _WAForgotPasswordSecreenState extends State<WAForgotPasswordSecreen> {
  final TextEditingController emailController = TextEditingController();
  bool isLoading = false;

  Future<void> handleForgotPassword() async {
    if (emailController.text.trim().isEmpty) {
      toast('Please enter your email', gravity: ToastGravity.CENTER);
      return;
    }
    setState(() => isLoading = true);
    final result = await AuthService().forgotPasword(email: emailController.text.trim());
    setState(() => isLoading = false);

    if (result['status'] == true) {
      toast(result['message'], gravity: ToastGravity.CENTER);
      WAVerificationScreen(email: emailController.text.trim(),).launch(context);
    } else {
      toast(result['message'] ?? 'Failed to send OTP', gravity: ToastGravity.CENTER);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: Container(
            margin: EdgeInsets.all(8),
            decoration: boxDecorationWithRoundedCorners(
              backgroundColor: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.arrow_back),
          ).onTap(() {
            finish(context);
          }),
        ),
        body: Container(
          height: context.height(),
          width: context.width(),
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                80.height,
                // Image.asset(
                //   'assets/wa_forgot_password.png',
                //   height: 120,
                // ),
                16.height,
                Text(
                  'Forgot Password',
                  style: boldTextStyle(size: 22),
                  textAlign: TextAlign.center,
                ),
                16.height,
                Text(
                  'Enter your email address below and we\'ll send you an OTP to reset your password.',
                  style: secondaryTextStyle(),
                  textAlign: TextAlign.center,
                ),
                30.height,
                AppTextField(
                  decoration: waInputDecoration(hint: 'Enter your email here', prefixIcon: Icons.email_outlined),
                  textFieldType: TextFieldType.EMAIL,
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                ),
                30.height,
                AppButton(
                  elevation: 0,
                  text: isLoading ? "Sending OTP..." : "Send OTP",
                  color: WAPrimaryColor,
                  textColor: Colors.white,
                  shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  width: context.width(),
                  onTap: handleForgotPassword,
                ),
              ],
            ).paddingAll(30),
          ),
        ),
      ),
    );
  }
}