import 'package:click_zone_app/component/WASelectBankComponent.dart';
import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/screen/WATopUpReceiptScreen.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';
import 'package:click_zone_app/utils/widgets/slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';

class Wadatascreen extends StatefulWidget {
   static String tag = '/WADataScreen';
  const Wadatascreen({super.key});

  @override
  State<Wadatascreen> createState() => _WadatascreenState();
}

class _WadatascreenState extends State<Wadatascreen> {

   TextEditingController amountController = TextEditingController(text: "\u002450");
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController pinController = TextEditingController();

  FocusNode cardFocusNode = FocusNode();
  FocusNode pinFocusNode = FocusNode();

  List<WACardModel> sendViaCardList = waSendViaCardList();
  WACardModel selectedCard = WACardModel(accountName: '', accountNumber: '', bankName: '');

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
          title: Text('Data Service', style: boldTextStyle(color: Colors.black, size: 20)),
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
               16.height,
                WASelectBankComponent(),
                16.height,
                 Container(
                  decoration: boxDecorationWithRoundedCorners(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      16.height,
                      Text('Data Type', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                DropdownButtonFormField(
                                  isExpanded: true,
                                  decoration: waInputDecoration(hint: "SME"),
                                  items: waYearList.map((String? value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value!, style: secondaryTextStyle()),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    //
                                  },).paddingOnly(left: 16, right: 16),

                16.height,
                Text('Data', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                DropdownButtonFormField(
                                  isExpanded: true,
                                  decoration: waInputDecoration(hint: "1.0GB - 30 DAYS"),
                                  items: waYearList.map((String? value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value!, style: secondaryTextStyle()),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    //
                                  },).paddingOnly(left: 16, right: 16),
                // AppTextField(
                //   autoFocus: false,
                //   decoration: waInputDecoration(hint: "1.0GB - 30 DAYS", bgColor: Colors.white, borderColor: Colors.grey),
                //   textFieldType: TextFieldType.NAME,
                //   keyboardType: TextInputType.name,
                //   controller: cardNumberController,
                //   focus: cardFocusNode,
                // ).paddingOnly(left: 16, right: 16),
                

                16.height,
                Text('Amount', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                AppTextField(
                  readOnly: true,
                  autoFocus: false,
                  decoration: waInputDecoration(hint: "1000", bgColor: Colors.transparent, borderColor: Colors.grey),
                  textFieldType: TextFieldType.NAME,
                  keyboardType: TextInputType.name,
                  controller: cardNumberController,
                  focus: cardFocusNode,
                ).paddingOnly(left: 16, right: 16),


                16.height,
                Text('Mobile Number', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                AppTextField(
                  autoFocus: false,
                  decoration: waInputDecoration(hint: "08034647463", bgColor: Colors.transparent, borderColor: Colors.grey),
                  textFieldType: TextFieldType.NAME,
                  keyboardType: TextInputType.name,
                  controller: cardNumberController,
                  focus: cardFocusNode,
                ).paddingOnly(left: 16, right: 16, bottom: 16),
                      ])).paddingOnly(left: 16, right: 16),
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
                    WATopUpReceiptScreen().launch(context);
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