import 'package:flutter/material.dart';
// import 'package:flutter/painting.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:click_zone_app/utils/WAWidgets.dart';

class WAStatisticsComponent extends StatefulWidget {
  static String tag = '/WAStatisticsComponent';

  const WAStatisticsComponent({super.key});

  @override
  WAStatisticsComponentState createState() => WAStatisticsComponentState();
}

class WAStatisticsComponentState extends State<WAStatisticsComponent> {
  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        waStatisticsWidget(title: "Income", amount: "N50,20555", image: 'assets/wa_down_left.png', color: Colors.red,).expand(),
        16.width,
        waStatisticsWidget(title: "Spent", amount: "N21,2455", image: 'assets/wa_up_right.png', color: Colors.green).expand(),
      ],
    ).paddingOnly(left: 16, right: 16);
  }
}
