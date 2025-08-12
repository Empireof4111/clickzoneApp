import 'package:click_zone_app/screen/WADashboardScreen.dart';
import 'package:click_zone_app/screen/WALoginScreen.dart';
import 'package:click_zone_app/services/authServices.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';

class WAMyProfileScreen extends StatefulWidget {
  static String tag = '/WAMyProfileScreen';

  const WAMyProfileScreen({super.key});

  @override
  WAMyProfileScreenState createState() => WAMyProfileScreenState();
}

class WAMyProfileScreenState extends State<WAMyProfileScreen> {
  final AuthService _authService = AuthService();
  
  String firsltName = '';
  String lastName = '';
  String email = '';
  String phoneNumber = '';
  String bankName = '';
  String accountNumber = '';

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    final user = await AuthService().getUser();
    if (user != null) {
      setState(() {
        firsltName = user.firstName;
        lastName = user.lastName;
        email = user.email;
        phoneNumber = user.phonenumber;
        bankName = user.bankName ?? 'Not provided';
        accountNumber = user.accountNumber ?? 'Not provided';
      });
    }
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
       appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Profile', style: boldTextStyle(color: Colors.black, size: 20)),
          centerTitle: true,
          automaticallyImplyLeading: false,
          elevation: 0.0, systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            24.height,
            CircleAvatar(
              radius: 48,
              backgroundImage: AssetImage('assets/profile.png'), // Replace with your asset
              backgroundColor: Colors.grey[200],
            ),
            16.height,
            Text('$firsltName $lastName', style: boldTextStyle(size: 22)),
            8.height,
            Text(email, style: secondaryTextStyle()),
            24.height,
            Divider(),
            16.height,
            ListTile(
              leading: Icon(Icons.phone, color: Colors.blue),
              title: Text('Phone Number', style: boldTextStyle()),
              subtitle: Text(phoneNumber, style: secondaryTextStyle()),
            ),
            ListTile(
              leading: Icon(Icons.account_balance, color: Colors.green),
              title: Text('Bank Name', style: boldTextStyle()),
              subtitle: Text(bankName, style: secondaryTextStyle()),
            ),
            ListTile(
              leading: Icon(Icons.credit_card, color: Colors.deepPurple),
              title: Text('Account Number', style: boldTextStyle()),
              subtitle: Text(accountNumber, style: secondaryTextStyle()),
              trailing: IconButton(
                icon: Icon(Icons.copy, color: Colors.grey),
                onPressed: () {
                  // Clipboard.setData(ClipboardData(text: '8034647463'));
                  toast('Account number copied!', gravity: ToastGravity.CENTER);
                },
              ),
            ),
            24.height,
           AppButton(
                                  elevation: 0,
                                    text: "Log Out",
                                    color: WAPrimaryColor,
                                    textColor: Colors.white,
                                    shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    width: context.width(),
                                    onTap: () async {
                                      await _authService.logout();
                                      WALoginScreen().launch(context, isNewTask: true);
                                    },
                                  ).paddingOnly(left: context.width() * 0.1, right: context.width() * 0.1),
          ],
        ),
      ),
    );
  }
}
