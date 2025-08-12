import 'package:click_zone_app/services/authServices.dart';
import 'package:click_zone_app/screen/WADashboardScreen.dart';
import 'package:click_zone_app/screen/WAForgotPasswordScreen.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/screen/WARegisterScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';

class WALoginScreen extends StatefulWidget {
  static String tag = '/WALoginScreen';

  const WALoginScreen({super.key});

  @override
  WALoginScreenState createState() => WALoginScreenState();
}

class WALoginScreenState extends State<WALoginScreen> {
  final _formKey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passWordFocusNode = FocusNode();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {}

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  Future<void> handleLogin() async {
    setState(() => isLoading = true);
    final result = await AuthService().login(
      emailController.text.trim(),
      passwordController.text.trim(),
    );
    setState(() => isLoading = false);

    if (result['status'] == true) {
      toast(result['message'], gravity: ToastGravity.CENTER);
      WADashboardScreen().launch(context, isNewTask: true);
    } else {
      toast(result['message'] ?? 'Login failed', gravity: ToastGravity.CENTER);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SizedBox(
          width: context.width(),
          height: context.height(),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: <Widget>[
                  20.height,
                  Container(
                    margin: EdgeInsets.all(16),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: <Widget>[
                        Container(
                          width: context.width(),
                          padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
                          margin: EdgeInsets.only(top: 55.0),
                          decoration: boxDecorationWithRoundedCorners(borderRadius: BorderRadius.circular(30)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 20),
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text("Login", style: boldTextStyle(size: 24))),
                                  SizedBox(height: 20),
                                  Text("Email", style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(hint: 'Enter your email here', prefixIcon: Icons.email_outlined),
                                    textFieldType: TextFieldType.EMAIL,
                                    keyboardType: TextInputType.emailAddress,
                                    controller: emailController,
                                    focus: emailFocusNode,
                                    nextFocus: passWordFocusNode,
                                    validator: (value) => value!.isEmpty ? 'Email required' : null,
                                  ),
                                  16.height,
                                  Text("Password", style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(hint: 'Enter your password here', prefixIcon: Icons.lock_outline),
                                    suffixIconColor: WAPrimaryColor,
                                    textFieldType: TextFieldType.PASSWORD,
                                    isPassword: true,
                                    keyboardType: TextInputType.visiblePassword,
                                    controller: passwordController,
                                    focus: passWordFocusNode,
                                    validator: (value) => value!.isEmpty ? 'Password required' : null,
                                  ),
                                  16.height,
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: GestureDetector(
                                      onTap: () {
                                        WAForgotPasswordSecreen().launch(context);
                                      },
                                      child: Text("Forgot password?", style: primaryTextStyle())),
                                  ),
                                  30.height,
                                  AppButton(
                                    elevation: 0,
                                    text: isLoading ? "Logging In..." : "Log In",
                                    color: WAPrimaryColor,
                                    textColor: Colors.white,
                                    shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    width: context.width(),
                                    onTap: () {
                                      if (!_formKey.currentState!.validate()) {
                                        toast('Please enter email and password', gravity: ToastGravity.CENTER);
                                        return;
                                      }
                                      handleLogin();
                                    },
                                  ).paddingOnly(left: context.width() * 0.1, right: context.width() * 0.1),
                                  30.height,
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Don\'t have an account?', style: primaryTextStyle(color: Colors.grey)),
                                      4.width,
                                      Text('Register here', style: boldTextStyle(color: Colors.black)),
                                    ],
                                  ).onTap(() {
                                    WARegisterScreen().launch(context);
                                  }).center(),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  16.height,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
