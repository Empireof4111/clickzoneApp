// ignore_for_file: file_names

import 'package:click_zone_app/screen/WAUpdatePasswordScreen.dart';
import 'package:click_zone_app/services/authServices.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:otp_text_field/otp_text_field.dart' as otp_field;
import 'package:otp_text_field/style.dart';
class WAVerificationScreen extends StatefulWidget {
  static String tag = '/WAVerificationScreen';
  final String email;

  const WAVerificationScreen({super.key, required this.email});

  @override
  WAVerificationScreenState createState() => WAVerificationScreenState();
}

class WAVerificationScreenState extends State<WAVerificationScreen> {
  String otpCode = '';
  bool isLoading = false;

  Future<void> handleVerifyOtp() async {
    if (otpCode.trim().isEmpty) {
      toast('Please enter the OTP code', gravity: ToastGravity.CENTER);
      return;
    }
    setState(() => isLoading = true);
    final result = await AuthService().verifyOtp(
      email: widget.email.trim(),
      otp: otpCode.trim(),
    );
    setState(() => isLoading = false);

    if (result['status'] == true) {
      toast(result['message'], gravity: ToastGravity.CENTER);
      WAUpdatePasswordScreen(email: widget.email.trim(),).launch(context);
    } else {
      toast(result['message'] ?? 'OTP verification failed', gravity: ToastGravity.CENTER);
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
                100.height,
                // Image.asset(
                //   'assets/wa_verification.png',
                // ),
                8.height,
                Text(
                  'Verification',
                  style: boldTextStyle(size: 20),
                  textAlign: TextAlign.center,
                ),
                16.height,
                Text(
                  'We have sent a 4 digit verification code to your mail. Please enter the code below to verify it\'s you',
                  style: secondaryTextStyle(),
                  textAlign: TextAlign.center,
                ),
                30.height,
                Wrap(
                  children: [
                    SizedBox(
                      height: 60,
                      child: otp_field.OTPTextField(
                        length: 4,
                        width: context.width(),
                        fieldWidth: 60,
                        style: boldTextStyle(size: 24),
                        textFieldAlignment: MainAxisAlignment.spaceBetween,
                        fieldStyle: FieldStyle.box,
                        otpFieldStyle: otp_field.OtpFieldStyle(
                          focusBorderColor: WAPrimaryColor,
                          backgroundColor: Colors.grey.withOpacity(0.1),
                          enabledBorderColor: Colors.transparent,
                        ),
                        onChanged: (value) {
                          otpCode = value;
                        },
                        onCompleted: (value) {
                          otpCode = value;
                        },
                      ),
                    ),
                  ],
                ),
                16.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('I didn\'t get the Code.', style: secondaryTextStyle()),
                    4.width,
                    Text('Resend Code', style: boldTextStyle(color: WAPrimaryColor)),
                  ],
                ),
                16.height,
                SizedBox(
                  width: context.width() * 0.5,
                  child: AppButton(
                    elevation: 0,
                    text: isLoading ? "Verifying..." : "Verify Me",
                    color: WAPrimaryColor,
                    textColor: Colors.white,
                    shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    width: context.width(),
                    onTap: handleVerifyOtp,
                  ),
                ),
              ],
            ).paddingAll(30),
          ),
        ),
      ),
    );
  }
}
