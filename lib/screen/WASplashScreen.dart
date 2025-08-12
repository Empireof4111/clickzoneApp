import 'package:click_zone_app/services/AuthServices.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/screen/WAWalkThroughScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/screen/WADashboardScreen.dart';
import 'package:click_zone_app/screen/WALoginScreen.dart';

class WASplashScreen extends StatefulWidget {
  static String tag = '/WASplashScreen';

  const WASplashScreen({super.key});

  @override
  WASplashScreenState createState() => WASplashScreenState();
}

class WASplashScreenState extends State<WASplashScreen> {
  final AuthService _authService = AuthService();
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    setStatusBarColor(WAPrimaryColor, statusBarIconBrightness: Brightness.light);
    await Future.delayed(Duration(seconds: 3));

    bool loggedIn = await _authService.isLoggedIn();
    if (mounted) {
      if (loggedIn) {
        WADashboardScreen().launch(context, isNewTask: true);
      } else {
        WALoginScreen().launch(context, isNewTask: true);
      }
    }
  }

  @override
  void dispose() {
    setStatusBarColor(Colors.white, statusBarIconBrightness: Brightness.dark);
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: WAPrimaryColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/wa_app_logo.png',
              color: Colors.white,
              fit: BoxFit.cover,
              height: 100,
              width: 100,
            ).center(),
          ],
        ),
      ),
    );
  }
}
