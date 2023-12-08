import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

tabBarText(title, tab, currentTab) {
  return Container(
      // decoration: BoxDecoration(
      //     color: currentTab == tab ? appColorYellow : Colors.transparent,
      //     borderRadius: BorderRadius.circular(100)),
      child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
    child: Tab(
      text: title,
      // style: setTextStyle(
      //     12, currentTab == tab ? FontWeight.w600 : FontWeight.w400),
      // textAlign: TextAlign.center,
    ),
  ));
}
