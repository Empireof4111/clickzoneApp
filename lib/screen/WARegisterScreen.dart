import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/screen/WALoginScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';
import 'package:click_zone_app/services/authServices.dart';

class WARegisterScreen extends StatefulWidget {
  static String tag = '/WARegisterScreen';

  const WARegisterScreen({super.key});

  @override
  WARegisterScreenState createState() => WARegisterScreenState();
}

class WARegisterScreenState extends State<WARegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var phoneNumberController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  FocusNode firstNameFocusNode = FocusNode();
  FocusNode lastNameFocusNode = FocusNode();
  FocusNode phoneNumberFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passWordFocusNode = FocusNode();
  FocusNode confirmPassWordFocusNode = FocusNode();

  bool isLoading = false;

  Future<void> handleRegister() async {
    if (passwordController.text != confirmPasswordController.text) {
      toast('Passwords do not match', gravity: ToastGravity.CENTER);
      return;
    }
    setState(() => isLoading = true);
    final result = await AuthService().register(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      phoneNumber: phoneNumberController.text.trim(),
    );
    setState(() => isLoading = false);

    if (result['status'] == true) {
      toast(result['message'], gravity: ToastGravity.CENTER);
      WALoginScreen().launch(context, isNewTask: true);
    } else {
      toast(result['message'] ?? 'Registration failed', gravity: ToastGravity.CENTER);
    }
  }

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                                  child: Text("Register", style: boldTextStyle(size: 24))),
                                20.height,
                                Text("First Name", style: boldTextStyle(size: 14)),
                                8.height,
                                AppTextField(
                                  decoration: waInputDecoration(hint: 'Enter your first name here', prefixIcon: Icons.person_outline_outlined),
                                  textFieldType: TextFieldType.NAME,
                                  keyboardType: TextInputType.name,
                                  controller: firstNameController,
                                  focus: firstNameFocusNode,
                                  nextFocus: lastNameFocusNode,
                                  validator: (value) => value!.isEmpty ? 'First name required' : null,
                                ),
                                16.height,
                                Text("Last Name", style: boldTextStyle(size: 14)),
                                8.height,
                                AppTextField(
                                  decoration: waInputDecoration(hint: 'Enter your last name here', prefixIcon: Icons.person_outline_outlined),
                                  textFieldType: TextFieldType.NAME,
                                  keyboardType: TextInputType.name,
                                  controller: lastNameController,
                                  focus: lastNameFocusNode,
                                  nextFocus: phoneNumberFocusNode,
                                  validator: (value) => value!.isEmpty ? 'Last name required' : null,
                                ),
                                16.height,
                                Text("Phone Number", style: boldTextStyle(size: 14)),
                                8.height,
                                AppTextField(
                                  decoration: waInputDecoration(hint: 'Enter your phone no. here', prefixIcon: Icons.phone_outlined),
                                  textFieldType: TextFieldType.NAME,
                                  keyboardType: TextInputType.number,
                                  controller: phoneNumberController,
                                  focus: phoneNumberFocusNode,
                                  nextFocus: emailFocusNode,
                                  validator: (value) => value!.isEmpty ? 'Phone number required' : null,
                                ),
                                16.height,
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
                                  nextFocus: confirmPassWordFocusNode,
                                  validator: (value) => value!.isEmpty ? 'Password required' : null,
                                ),
                                16.height,
                                Text("Confirm Password", style: boldTextStyle(size: 14)),
                                8.height,
                                AppTextField(
                                  decoration: waInputDecoration(hint: 'Re-type password', prefixIcon: Icons.lock_outline),
                                  suffixIconColor: WAPrimaryColor,
                                  textFieldType: TextFieldType.PASSWORD,
                                  isPassword: true,
                                  keyboardType: TextInputType.visiblePassword,
                                  controller: confirmPasswordController,
                                  focus: confirmPassWordFocusNode,
                                  validator: (value) => value!.isEmpty ? 'Confirm password required' : null,
                                ),
                                30.height,
                                AppButton(
                                  elevation: 0,
                                  text: isLoading ? "Registering..." : "Register Account",
                                  color: WAPrimaryColor,
                                  textColor: Colors.white,
                                  shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                  width: context.width(),
                                  onTap: () {
                                    if (!_formKey.currentState!.validate()) {
                                      toast('Please fill all fields correctly', gravity: ToastGravity.CENTER);
                                      return;
                                    }
                                    handleRegister();
                                  },
                                ).paddingOnly(left: context.width() * 0.1, right: context.width() * 0.1),
                                30.height,
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Already have an account?', style: primaryTextStyle(color: Colors.grey)),
                                    4.width,
                                    Text('Log In here', style: boldTextStyle(color: Colors.black)),
                                  ],
                                ).onTap(() {
                                  finish(context);
                                }).center(),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
