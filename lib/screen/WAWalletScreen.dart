import 'package:click_zone_app/component/WACardComponent.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:click_zone_app/component/PurchaseButton.dart';
import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';

class WAWalletScreen extends StatefulWidget {
  static String tag = '/WAWalletScreen';

  const WAWalletScreen({super.key});

  @override
  WAWalletScreenState createState() => WAWalletScreenState();
}

class WAWalletScreenState extends State<WAWalletScreen> {
  List<WAWalletUserModel> walletUserList = waWalletUserList();
  List<WACardModel> walletList = waCardList();
  List<WATransactionModel> transactionList = waTransactionList();

  PageController? pageController;
  int currentPosition = 1;

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    pageController = PageController(initialPage: currentPosition, viewportFraction: 0.8);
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
     appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Wallets', style: boldTextStyle(color: Colors.black, size: 20)),
          centerTitle: true,
          automaticallyImplyLeading: false,
          elevation: 0.0, systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        itemCount: 1,
        itemBuilder: (context, index) {
          final card = walletList[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 24.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [WAPrimaryColor, WAPrimaryColor.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: WAPrimaryColor.withOpacity(0.2),
                  blurRadius: 10,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Decorative circles for credit card effect
                Positioned(
                  top: -30,
                  right: -30,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -20,
                  left: -20,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.account_balance_wallet, color: Colors.white, size: 28),
                          Spacer(),
                          Icon(Icons.credit_card, color: Colors.white70, size: 28),
                        ],
                      ),
                      SizedBox(height: 24),
                      Text(
                        "8034647463" ?? "8034647463",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Spacer(),
                          IconButton(
                            icon: Icon(Icons.copy, color: Colors.white, size: 20),
                            tooltip: 'Copy Account Number',
                            onPressed: () {
                              if (("card.accountNumber" ?? "").isNotEmpty) {
                                Clipboard.setData(ClipboardData(text: "card.accountNumber"!));
                                toast('Account number copied!', gravity: ToastGravity.CENTER);
                              }
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Account Name', style: secondaryTextStyle(color: Colors.white70)),
                              SizedBox(height: 2),
                              Text(
                                "Basiru Yusif" ?? "Basiru Yusif",
                                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('Bank Name', style: secondaryTextStyle(color: Colors.white70)),
                              SizedBox(height: 2),
                              Text(
                                "Opay" ?? "Opay",
                                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
