import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class WASelectedBillComponent extends StatefulWidget {
  static String tag = '/WASelectedBillComponent';
  const WASelectedBillComponent({super.key});

  @override
  State<WASelectedBillComponent> createState() => _WASelectedBillComponentState();
}

class _WASelectedBillComponentState extends State<WASelectedBillComponent> {

  List<WAElectricityModel> electricityList = waElectriciryList();
  WAElectricityModel? selectedElectiricity;

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    // Any initial setup
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
      return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        direction: Axis.horizontal,
        spacing: 16,
        children: electricityList.map((cardItem) {
          bool isSelected = selectedElectiricity == cardItem;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedElectiricity = cardItem;
              });
            },
            child: Stack(
              children: [
                Container(
                  height: 150,
                  width: 140,
                  padding: EdgeInsets.all(16),
                  decoration: boxDecorationWithRoundedCorners(
                    backgroundColor: isSelected ? Colors.white: Colors.white,
                    border: Border.all(
                      color: isSelected ? WAPrimaryColor : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(cardItem.image!, height: 40, width: 40, fit: BoxFit.fill),
                      8.height,
                      Text(cardItem.title!, style: boldTextStyle(size: 12)),
                    ],
                  ),
                ),
                if (isSelected)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: WAPrimaryColor,
                      ),
                      child: Icon(Icons.check, size: 16, color: Colors.white),
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ).paddingAll(16),
    );
  }
}