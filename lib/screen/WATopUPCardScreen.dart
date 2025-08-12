import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/component/WASelectBankComponent.dart';
import 'package:click_zone_app/component/WASendViaComponent.dart';
import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/screen/WATopUpReceiptScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';
import 'package:click_zone_app/utils/widgets/slider.dart';

class WATopUPCardScreen extends StatefulWidget {
  static String tag = '/WATopUPCardScreen';

  const WATopUPCardScreen({super.key});

  @override
  WATopUPCardScreenState createState() => WATopUPCardScreenState();
}

class WATopUPCardScreenState extends State<WATopUPCardScreen> {
  TextEditingController amountController = TextEditingController(text: "\u002450");
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController pinController = TextEditingController();

  FocusNode cardFocusNode = FocusNode();
  FocusNode pinFocusNode = FocusNode();

  List<WACardModel> sendViaCardList = waSendViaCardList();
  WACardModel selectedCard = WACardModel(accountName: 'Basiru Yusif', accountNumber: '8034647463', bankName: 'Opay');

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    selectedCard = sendViaCardList[0];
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
          backgroundColor: Colors.white,
          title: Text('Top Up to Card', style: boldTextStyle(color: Colors.black, size: 20)),
          leading: Container(
            margin: EdgeInsets.all(8),
            child: Icon(Icons.arrow_back),
          ).onTap(() {
            finish(context);
          }),
          centerTitle: true,
          elevation: 0.0, systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        body: Container(
          height: context.height(),
          width: context.width(),
          padding: EdgeInsets.only(top: 60),
          // decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/wa_bg.jpg'), fit: BoxFit.cover)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 16.height,
                // Text('Select Mobile Operator', style: boldTextStyle(size: 16)).paddingLeft(16),
                8.height,
                WASelectBankComponent(),
                
                16.height,

                Container(
                  decoration: boxDecorationWithRoundedCorners(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      16.height,
                    Text('Amount', style: boldTextStyle(size: 16)).paddingLeft(16),
                AppTextField(
                  controller: amountController,
                  autoFocus: false,
                  textAlign: TextAlign.center,
                  textFieldType: TextFieldType.OTHER,
                  keyboardType: TextInputType.number,
                  textStyle: TextStyle(fontSize: 22),
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.withOpacity(0.5))),
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.withOpacity(0.5))),
                  ),
                ).paddingOnly(left: 16, right: 16),
                16.height,
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runAlignment: WrapAlignment.center,
                  spacing: 16,
                  children: List.generate(
                    amountList.length,
                    (index) {
                      return Container(
                        decoration: boxDecorationWithRoundedCorners(backgroundColor: WAPrimaryColor.withOpacity(0.2), borderRadius: BorderRadius.circular(18)),
                        padding: EdgeInsets.only(left: 22, right: 22, top: 8, bottom: 8),
                        child: Text('\u20A6${amountList[index]}', style: secondaryTextStyle(color: WAPrimaryColor)),
                      ).onTap(
                        () {
                          amountController.text = amountList[index]!;
                          setState(() {});
                        },
                      );
                    },
                  ),
                ).center(),
                24.height,
                Text("Mobile Number", style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                AppTextField(
                  autoFocus: false,
                  decoration: waInputDecoration(hint: "08000000000", bgColor: Colors.white, borderColor: Colors.grey),
                  textFieldType: TextFieldType.NAME,
                  keyboardType: TextInputType.name,
                  controller: cardNumberController,
                  focus: cardFocusNode,
                ).paddingOnly(left: 16, right: 16, bottom: 16),
                
                  ],),
                ).paddingOnly(left: 16, right: 16),
                
                18.height,
               Padding(
  padding: const EdgeInsets.only(left: 16, right: 16),
  child: SizedBox(
    child: Text.rich(
      TextSpan(
        text: 'By clicking wipe you agree with our ',
        style: TextStyle(color: Colors.black, fontSize: 14), // base text style
        children: [
          TextSpan(
            text: 'Terms and condition',
            style: TextStyle(color: WAPrimaryColor, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: ' and our ',
          ),
          TextSpan(
            text: 'privacy policy',
            style: TextStyle(color: WAPrimaryColor, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    ),
  ),
),

                18.height,
                SliderButton(
                  buttonSize: 50,
                  backgroundColor: WAPrimaryColor,
                  dismissible: false,
                  action: () {
                 
                  },
                  label: Text("Swipe for Top Up", style: boldTextStyle()),
                  icon: Icon(Icons.arrow_forward, color: WAPrimaryColor),
                ).paddingOnly(top: 16, bottom: 16).center(),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
