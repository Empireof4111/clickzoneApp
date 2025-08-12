import 'package:click_zone_app/screen/WADashboardScreen.dart';
import 'package:click_zone_app/screen/WALoginScreen.dart';
import 'package:click_zone_app/services/authServices.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class WAUpdatePasswordScreen extends StatefulWidget {
  static const String tag = '/WAUpdatePasswordScreen';
  final String email;

  const WAUpdatePasswordScreen({super.key, required this.email});

  @override
  State<WAUpdatePasswordScreen> createState() => _WAUpdatePasswordScreenState();
}

class _WAUpdatePasswordScreenState extends State<WAUpdatePasswordScreen> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isLoading = false;
  bool obscureNew = true;
  bool obscureConfirm = true;

  Future<void> handleUpdatePassword() async {
    if (newPasswordController.text.trim().isEmpty || confirmPasswordController.text.trim().isEmpty) {
      toast('Please fill all fields', gravity: ToastGravity.CENTER);
      return;
    }
    if (newPasswordController.text.trim() != confirmPasswordController.text.trim()) {
      toast('Passwords do not match', gravity: ToastGravity.CENTER);
      return;
    }
    setState(() => isLoading = true);
    final result = await AuthService().updatePassword(
      email: widget.email.trim(), 
      newPassword: newPasswordController.text.trim(),
    );
    setState(() => isLoading = false);

    if (result['status'] == true) {
      toast(result['message'], gravity: ToastGravity.CENTER);
      WALoginScreen().launch(context, isNewTask: true);
    } else {
      toast(result['message'] ?? 'Password update failed', gravity: ToastGravity.CENTER);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Password', style: boldTextStyle(size: 20)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black).onTap(() {
          finish(context);
        }),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            84.height,
            Text('New Password', style: boldTextStyle()),
            8.height,
            AppTextField(
              suffixIconColor: WAPrimaryColor,
              textFieldType: TextFieldType.PASSWORD,
              isPassword: true,
              keyboardType: TextInputType.visiblePassword,
              controller: newPasswordController,
              obscureText: obscureNew,
              decoration: waInputDecoration(
                hint: 'Enter new password', prefixIcon: Icons.lock_outline
              ),
            ),
            16.height,
            Text('Confirm Password', style: boldTextStyle()),
            8.height,
            AppTextField(
              suffixIconColor: WAPrimaryColor,
              controller: confirmPasswordController,
              textFieldType: TextFieldType.PASSWORD,
              obscureText: obscureConfirm,
              decoration: waInputDecoration(
                hint: 'Re-enter new password',
                prefixIcon: Icons.lock_outline
              ),
            ),
            32.height,
            AppButton(
              elevation: 0,
              text: isLoading ? "Updating..." : "Update Password",
              color: WAPrimaryColor,
              textColor: Colors.white,
              shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              width: context.width(),
              onTap: handleUpdatePassword,
            ).paddingOnly(left: context.width() * 0.1, right: context.width() * 0.1),
          ],
        ),
      ),
    );
  }
}