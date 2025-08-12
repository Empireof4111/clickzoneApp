import 'package:click_zone_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';

class WASelectBankComponent extends StatefulWidget {
  static String tag = '/WASelectBankComponent';

  const WASelectBankComponent({super.key});

  @override
  WASelectBankComponentState createState() => WASelectBankComponentState();
}

class WASelectBankComponentState extends State<WASelectBankComponent> {
  List<WABillPayModel> selectBankList = waSelectBillList();
  WABillPayModel? selectedBank; // Selected bank value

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

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: boxDecorationWithRoundedCorners(),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Wrap(
            direction: Axis.horizontal,
            spacing: 8,
            children: selectBankList.map((cardItem) {
              bool isSelected = selectedBank == cardItem;
        
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedBank = cardItem;
                  });
                },
                child: Stack(
                  children: [
                    Container(
                      height: 80,
                      width: 80,
                      padding: EdgeInsets.all(10),
                      decoration: boxDecorationWithRoundedCorners(
                        backgroundColor: isSelected ? Colors.white: Colors.white,
                        border: Border.all(
                          color: isSelected ? WAPrimaryColor : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Image.asset(cardItem.image!, height: 40, width: 40, fit: BoxFit.fill,),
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
        ),
      ),
    );
  }

}
