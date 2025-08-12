import 'package:click_zone_app/component/WAStatisticsComponent.dart';
import 'package:click_zone_app/screen/WABillPayScreen.dart';
import 'package:click_zone_app/screen/WACableScreen.dart';
import 'package:click_zone_app/screen/WATopUPCardScreen.dart';
import 'package:click_zone_app/screen/WADataScreen.dart';
import 'package:click_zone_app/screen/WATopUpReceiptScreen.dart';
import 'package:click_zone_app/screen/WAWalletScreen.dart';
import 'package:click_zone_app/services/AuthServices.dart';
import 'package:click_zone_app/services/UserServices.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/component/WATransactionComponent.dart';
import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';

class WAHomeScreen extends StatefulWidget {
  static String tag = '/WAHomeScreen';

  const WAHomeScreen({super.key});

  @override
  WAHomeScreenState createState() => WAHomeScreenState();
}

class WAHomeScreenState extends State<WAHomeScreen> {
  List<WACardModel> cardList = waCardList();
  List<WAOperationsModel> operationsList = waOperationList();
  List<WATransactionModel> transactionList = waTransactionList();

  String userFirstName = '';
  String userBalance = '0.00';
  String userId = '';
  String bankName = '';
  String accountNumber = '';

  @override
  void initState() {
    super.initState();
    fetchUserInfo();
    fetchUserBalance();
  }
 
  Future<void> fetchUserInfo() async {
    final user = await AuthService().getUser();
    if (user != null) {
      setState(() {
        userFirstName = user.firstName;
        bankName = user.bankName;
        accountNumber = user.accountNumber;
      });
    }
    
  }

Future<void> fetchUserBalance() async {
    final user = await AuthService().getUser();
    if (user != null) {
      userId = user.id;
      double balance = await UserServices().userBalance(userId);
      setState(() {
        userBalance = balance.toStringAsFixed(2);
      });
    }
  }


  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  Future<double> getBalance() async {
  final user = await AuthService().getUser();
  if (user != null) {
    return await UserServices().userBalance(user.id);
  }
  return 0.0;
}

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async {
            await fetchUserInfo();
            await fetchUserBalance();
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 14,
                          height: 40,
                          child: Icon(Icons.person, color: WAPrimaryColor,),
                        ),
                        Row(
                          children: [
                            Text('Hi,', style: secondaryTextStyle(size: 12, color: WAPrimaryColor, weight: FontWeight.bold)),
                            4.width,
                            Text(userFirstName, style: boldTextStyle(size: 16)), // <-- Show user's first name
                          ],
                        ).paddingOnly(left: 20),
                      ],
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      // decoration: boxDecorationWithRoundedCorners(
                      //   backgroundColor: Colors.white,
                      //   borderRadius: BorderRadius.circular(12),
                      //   border: Border.all(color: Colors.grey.withOpacity(0.2)),
                      // ),
                      alignment: Alignment.center,
                      child: Stack(
                        alignment: AlignmentDirectional.topEnd,
                        children: [
                          Icon(Icons.add_alert, color: WAPrimaryColor),
                          Positioned(
                            top: 3,
                            right: 3,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ).paddingOnly(left: 16, right: 16, bottom: 8),
               4.height,
               Container(
                width: context.width(),
                margin: EdgeInsets.only(left: 16, right: 16),
                 decoration: BoxDecoration(
                  color: WAPrimaryColor,
                  borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: Container(
                  padding: EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                            //main Balance Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('Main Balance',style: secondaryTextStyle(color: Colors.white, weight: FontWeight.bold, size: 14),),
                                 6.width,
                                  Icon(Icons.visibility,color: Colors.white, size: 16,)
                                ],
                              ),
                              FutureBuilder<double>(
                                future: getBalance(),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState == ConnectionState.waiting) {
                                    return Text('₦...', style: boldTextStyle(color: Colors.white, size: 26));
                                  }
                                  return Text('₦${snapshot.data?.toStringAsFixed(2) ?? "0.00"}', style: boldTextStyle(color: Colors.white, size: 26));
                                },
                              ),
                              4.height,
                              AppButton(
                                height: 8,
                                textStyle: TextStyle(fontSize: 14, color: WAPrimaryColor,),
                                padding: EdgeInsets.only(left: 16, right: 16, top: 6, bottom: 6),
                                        text: "Fund wallet",
                                        color: Colors.white,
                                        elevation: 0,
                                        shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                                        // width: 6,
                                        onTap: () {
                                         WAWalletScreen().launch(context);
                                        }),
                            ],
                          ),
                      
                       SizedBox(
                        height: 80, // Must give height
                        child: VerticalDivider(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          thickness: 1,
                        ),
                      ),
                      
                       //Loadn Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('Loan Balance',style: secondaryTextStyle(color: Colors.white, weight: FontWeight.bold, size: 14),),
                                 6.width,
                                  Icon(Icons.visibility,color: Colors.white, size: 16,)
                                
                                ],
                              ),
                              Text('₦0.00',style: boldTextStyle(color: Colors.white,size: 26),),
                              4.height,
                              AppButton(
                                height: 8,
                                textStyle: TextStyle(fontSize: 14, color: WAPrimaryColor,),
                                padding: EdgeInsets.only(left: 16, right: 16, top: 6, bottom: 6),
                                        text: "Eligibility",
                                        color: Colors.white,
                                        elevation: 0,
                                        shapeBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                                        // width: 6,
                                        onTap: () {
                                         
                                        }),
                            ],
                          )
                       
                        ],
                      ),
                      Divider(
                        color: Colors.white,
                        thickness: 1,
                      ),
                      //Account number section
                      Container(
                        width: SizeConfig.screenWidth,
                        height: 40,
                        decoration: boxDecorationWithRoundedCorners(
                          borderRadius: BorderRadius.circular(10),
                          backgroundColor: const Color.fromARGB(255, 56, 44, 136),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(width: 140,child: Text(bankName, style: secondaryTextStyle(color: Colors.white, size: 16), overflow: TextOverflow.ellipsis,),),
                            Text(accountNumber, style: boldTextStyle(color: Colors.white, size: 16)),
                            Icon(Icons.copy, color: Colors.white, size: 20).onTap(() {
                              toast('Copied to clipboard');
                            }),
                          ],
                        ).paddingOnly(left: 16, right: 16
                      ))
                    ],
                  ),
                ),
               ),
                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Wrap(
                //     direction: Axis.horizontal,
                //     spacing: 16,
                //     children: cardList.map((cardItem) {
                //       return WACardComponent(cardModel: cardItem);
                //     }).toList(),
                //   ).paddingAll(16),
                // ),
                14.height,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text('Statistic', style: boldTextStyle(size: 16)),
                //     // Icon(Icons.play_arrow, color: Colors.grey).onTap(() {
                //     //   WAOperatorsScreen().launch(context);
                //     // }),
                //   ],
                // ).paddingOnly(left: 16, right: 16),
                // 8.height,
                WAStatisticsComponent(),
                // 8.height,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text('Services', style: boldTextStyle(size: 20)),
                  // Icon(Icons.play_arrow, color: Colors.grey).onTap(() {
                  //   WAOperatorsScreen().launch(context);
                  // }),
                //   ],
                // ).paddingOnly(left: 16, right: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child:Container(
                    padding: EdgeInsets.all(8),
                    decoration: boxDecorationWithRoundedCorners(
                      backgroundColor: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: defaultBoxShadow(),
                    ),
                    width: SizeConfig.screenWidth,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
          
                        Container(
                          width: 70,
                          height: 100,
                          decoration: boxDecorationWithRoundedCorners(
                            backgroundColor: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: defaultBoxShadow(),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                clipBehavior: Clip.antiAlias,
                                decoration: boxDecorationWithRoundedCorners(
                                  backgroundColor: WAPrimaryColorLight,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: defaultBoxShadow(),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Image.asset('assets/airtime.png', width: 60, height: 60, fit: BoxFit.cover,color: WAPrimaryColor,),
                                ),),
                              8.height,
                              Text('Airtime', style: boldTextStyle(size: 14)),
                            ],
                          ).onTap(() {
                            WATopUPCardScreen().launch(context);
                          }),
                        ),
                        Container(
                          width: 80,
                          height: 100,
                          decoration: boxDecorationWithRoundedCorners(
                            backgroundColor: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: defaultBoxShadow(),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                clipBehavior: Clip.antiAlias,
                                decoration: boxDecorationWithRoundedCorners(
                                  backgroundColor: WAPrimaryColorLight,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: defaultBoxShadow(),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Image.asset('assets/data.png', width: 30, height: 30, fit: BoxFit.cover, color: WAPrimaryColor,),
                                ),),
                              8.height,
                              Text('Data', style: boldTextStyle(size: 14)),
                            ],
                          ).onTap(() {
                            Wadatascreen().launch(context);
                          }),
                        ),
                      
                        Container(
                          width: 80,
                          height: 100,
                          decoration: boxDecorationWithRoundedCorners(
                            backgroundColor: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: defaultBoxShadow(),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                clipBehavior: Clip.antiAlias,
                                decoration: boxDecorationWithRoundedCorners(
                                  backgroundColor: WAPrimaryColorLight,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: defaultBoxShadow(),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Image.asset('assets/tv.png', width: 30, height: 30, fit: BoxFit.cover,color: WAPrimaryColor,),
                                ),),
                              8.height,
                              Text('Cable', style: boldTextStyle(size: 14)),
                            ],
                          ).onTap(() {
                            WACableScreen().launch(context);
                          }),
                        ),
                      
                        Container(
                          width: 80,
                          height: 100,
                          decoration: boxDecorationWithRoundedCorners(
                            backgroundColor: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: defaultBoxShadow(),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                clipBehavior: Clip.antiAlias,
                                decoration: boxDecorationWithRoundedCorners(
                                  backgroundColor: WAPrimaryColorLight,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: defaultBoxShadow(),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Image.asset('assets/electricity.png', width: 30, height: 30, fit: BoxFit.cover, color: WAPrimaryColor,),
                                ),),
                              8.height,
                              Text('Electricity', style: boldTextStyle(size: 14)),
                            ],
                          ).onTap(() {
                            WABillPayScreen().launch(context);
                          }),
                        ),
                     
          
                      ],
                    ),
                  ),
                ),
                
                
                16.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Transactions', style: boldTextStyle(size: 16)),
                    GestureDetector(
                      onTap: () {
                       WATopUpReceiptScreen().launch(context); 
                      },
                      child: Icon(Icons.play_arrow, color: Colors.grey,size: 20,)),
                  ],
                ).paddingOnly(left: 16, right: 16),
                8.height,
                Column(
                  children: transactionList.map((transactionItem) {
                    return WATransactionComponent(transactionModel: transactionItem);
                  }).toList(),
                ),
                8.height,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
