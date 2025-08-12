import 'package:click_zone_app/model/WalletAppModel.dart';
import 'package:click_zone_app/utils/WAColors.dart';
import 'package:click_zone_app/utils/WADataGenerator.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class WASelectedCableComponent extends StatefulWidget {

  static String tag = '/WASelectedCableComponent';
  
  const WASelectedCableComponent({super.key});

  @override
  State<WASelectedCableComponent> createState() => _WASelectedCableComponentState();
}

class _WASelectedCableComponentState extends State<WASelectedCableComponent> {
  List<WACablePayModel> cableList = waCablePayList();
  WACablePayModel? selectedCable;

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
        children: cableList.map((cardItem) {
          bool isSelected = selectedCable == cardItem;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCable = cardItem;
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
                  child:   Image.asset(cardItem.image!, height: 40, width: 40, fit: BoxFit.fill),
    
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