// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:click_zone_app/screen/WAHomeScreen.dart';
import 'package:click_zone_app/screen/WAMyProfileScreen.dart';
import 'package:click_zone_app/screen/WAStatisticsScreen.dart';
import 'package:click_zone_app/screen/WAWalletScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';

class WADashboardScreen extends StatefulWidget {
  static String tag = '/WADashboardScreen';

  const WADashboardScreen({super.key});

  @override
  WADashboardScreenState createState() => WADashboardScreenState();
}

class WADashboardScreenState extends State<WADashboardScreen> {
  int _selectedIndex = 0;
  final _pages = <Widget>[
    WAHomeScreen(),
    WAWalletScreen(),
    WAStatisticScreen(),
    WAMyProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages.elementAt(_selectedIndex),
  bottomNavigationBar: BottomNavigationBar(
    elevation: 0.1,
    backgroundColor: Colors.white,
    currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: WAPrimaryColor,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
            BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Notifications'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Settings'),
          ],
      ),
    );
  }
}
