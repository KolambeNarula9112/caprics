import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

tabBarText(title, tab, currentTab) {
  return
  Container(
    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
    child: Tab(
      text: title,
      // child: Container(
      //     // margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 4),
      //     child: Text(title)),
    ),
  );
}
