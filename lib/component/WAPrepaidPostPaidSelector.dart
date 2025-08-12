import 'package:click_zone_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class WAPrepaidPostpaidSelector extends StatefulWidget {
    final Function(String) onSelected;
  const WAPrepaidPostpaidSelector({super.key, required this.onSelected});

  @override
  State<WAPrepaidPostpaidSelector> createState() => _WAPrepaidPostpaidSelectorState();
}

class _WAPrepaidPostpaidSelectorState extends State<WAPrepaidPostpaidSelector> {
   String selectedOption = "Prepaid"; // Default selected
  @override
  Widget build(BuildContext context) {
     return Padding(
       padding: const EdgeInsets.all(8.0),
       child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        // crossAxisAlignment: CrossAxisAlignment.spacebetween,
        children: ["Prepaid", "Postpaid"].map((option) {
          bool isSelected = selectedOption == option;
       
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedOption = option;
              });
              widget.onSelected(option); // Return the selected value
            },
            child: Stack(
              children: [
                SizedBox(
                  width: SizeConfig.screenWidth,
                  child: Container(
                    height: 50,
                    width: 150,
                    decoration: boxDecorationWithRoundedCorners(
                      backgroundColor: isSelected ? WAPrimaryColor : WAPrimaryColorLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      option,
                      style: boldTextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        size: 14,
                      ),
                    ).center(),
                  )
                ),
       
                if (isSelected)
                  Positioned(
                    top: 4,
                    right: 6,
                    child: Icon(Icons.check_circle, color: Colors.white, size: 18),
                  ),
              ],
            ),
          );
        }).toList(),
           ),
     );
  }
}