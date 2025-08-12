// ignore_for_file: file_names

import 'package:click_zone_app/component/WAPrepaidPostPaidSelector.dart';
import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';
import 'package:click_zone_app/utils/widgets/slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';

class WABillPayScreen extends StatefulWidget {
  static String tag = '/WABillPayScreen';

  const WABillPayScreen({super.key});

  @override
  WABillPayScreenState createState() => WABillPayScreenState();
}

class WABillPayScreenState extends State<WABillPayScreen> {

  TextEditingController iucNumber = TextEditingController();
  TextEditingController userNamecontroller = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController meternumberController = TextEditingController();

  FocusNode cardFocusNode = FocusNode();
  FocusNode pinFocusNode = FocusNode();

  // List<WACablePayModel> sendViaCardList = waCablePayList();
  // WACablePayModel selectedCard = WACablePayModel();
  List<WAElectricityModel> electricityList = waElectriciryList();
WAElectricityModel? selectedElectiricity;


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
   
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Electricity Service', style: boldTextStyle(color: Colors.black, size: 20)),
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
               Container(
                  decoration: boxDecorationWithRoundedCorners(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      16.height,
                      WAPrepaidPostpaidSelector(
                    onSelected: (selected) {
                      print("Selected option: $selected");
                      // You can store it in a variable too
                    },
                        ).paddingOnly(bottom: 16),

                    ])).paddingOnly(left: 16, right: 16),
                  
                     
                // WASelectedBillComponent(),
                
                16.height,

                Container(
                  decoration: boxDecorationWithRoundedCorners(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    16.height,
                       Text('DISCO Name', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
 
                DropdownButtonFormField(
                                  isExpanded: true,
                                  decoration: waInputDecoration(hint: "Abuja Electricity Distribution Company"),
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
                Text('Meter Number', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,

                AppTextField(
                  autoFocus: false,
                  decoration: waInputDecoration(hint: "1848533", bgColor: Colors.transparent, borderColor: Colors.grey),
                  textFieldType: TextFieldType.NUMBER,
                  keyboardType: TextInputType.name,
                  controller: meternumberController,
                  focus: cardFocusNode,
                ).paddingOnly(left: 16, right: 16),
                
                16.height,
                Text('Name', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                AppTextField(
                  readOnly: true,
                  autoFocus: false,
                  decoration: waInputDecoration(hint: "Abubakar", bgColor: WAPrimaryColorLight, borderColor: Colors.grey),
                  textFieldType: TextFieldType.NAME,
                  keyboardType: TextInputType.name,
                  controller: userNamecontroller,
                  focus: cardFocusNode,
                ).paddingOnly(left: 16, right: 16),

                16.height,
                Text('Amount', style: boldTextStyle(size: 16)).paddingLeft(16),
                16.height,
                AppTextField(
                  autoFocus: false,
                  decoration: waInputDecoration(hint: "1000", bgColor: Colors.transparent, borderColor: Colors.grey),
                  textFieldType: TextFieldType.NAME,
                  keyboardType: TextInputType.name,
                  controller: amountController,
                  focus: cardFocusNode,
                ).paddingOnly(left: 16, right: 16,bottom: 16),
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
                    // WATopUpReceiptScreen(card: selectedCable).launch(context);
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
