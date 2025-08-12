import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/component/WASendViaComponent.dart';
import 'package:click_zone_app/screen/WADashboardScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WAMultiplePointedEdgeClipper.dart';
import 'package:click_zone_app/utils/WAMySeperator.dart';

class WATopUpReceiptScreen extends StatefulWidget {
  static String tag = '/WATopUpReceiptScreen';

  // final WACardModel? card;

  const WATopUpReceiptScreen({super.key, });

  @override
  WATopUpReceiptScreenState createState() => WATopUpReceiptScreenState();
}

class WATopUpReceiptScreenState extends State<WATopUpReceiptScreen> {
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    setStatusBarColor(Colors.white, statusBarIconBrightness: Brightness.dark);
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
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Top Up Receipt', style: boldTextStyle(color: Colors.black, size: 20)),
          centerTitle: true,
          elevation: 0.0,
          automaticallyImplyLeading: false, systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        body: Container(
          height: context.height(),
          padding: EdgeInsets.only(top: 60, bottom: 16),
          width: context.width(),
          child: SingleChildScrollView(
            child: Stack(
              alignment: AlignmentDirectional.topCenter,
              children: [
                ClipPath(
                  clipper: MultiplePointedEdgeClipper(),
                  child: Container(
                    decoration: boxDecorationRoundedWithShadow(16, shadowColor: Colors.grey.withOpacity(0.3)),
                    margin: EdgeInsets.only(left: 16, right: 16, top: 100),
                    padding: EdgeInsets.only(top: 110, left: 16, right: 16, bottom: 50),
                    width: context.width(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Done!', style: secondaryTextStyle()).center(),
                        4.height,
                        Text('Top up Completed', style: boldTextStyle(size: 18)).center(),
                        8.height,
                        Text('Total Top up Amount', style: secondaryTextStyle()).center(),
                        4.height,
                        Text('\$500.00', style: boldTextStyle(size: 18)).center(),
                        16.height,
                        WAMySeparator(color: Colors.grey.withOpacity(0.2), height: 2),
                        16.height,
                        Text('Top Up Destination', style: secondaryTextStyle()),
                        16.height,
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [WAPrimaryColor, WAPrimaryColor.withOpacity(0.8)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: WAPrimaryColor.withOpacity(0.1),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: Colors.white,
                                child: Icon(Icons.account_balance, color: WAPrimaryColor, size: 32),
                              ),
                              16.width,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Basiru Yusif', style: boldTextStyle(color: Colors.white, size: 16)),
                                    4.height,
                                    Text('Opay', style: secondaryTextStyle(color: Colors.white70)),
                                    8.height,
                                    Row(
                                      children: [
                                        Text('8034647463', style: boldTextStyle(color: Colors.white, size: 16)),
                                        8.width,
                                        GestureDetector(
                                          onTap: () {
                                            Clipboard.setData(ClipboardData(text: '8034647463'));
                                            toast('Account number copied!', gravity: ToastGravity.CENTER);
                                          },
                                          child: Icon(Icons.copy, color: Colors.white70, size: 18),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        16.height,
                        AppButton(
                          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                          text: "Back to home",
                          color: WAPrimaryColor,
                          textColor: Colors.white,
                          shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          onTap: () {
                            WADashboardScreen().launch(context, isNewTask: true);
                          },
                        ).center(),
                        16.height,
                        Text('Download Receipt', style: boldTextStyle(color: WAPrimaryColor, size: 14)).center(),
                      ],
                    ),
                  ),
                ),
                Image.asset('assets/wa_credit_card_bg.png', height: 200, width: 200, fit: BoxFit.cover),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
