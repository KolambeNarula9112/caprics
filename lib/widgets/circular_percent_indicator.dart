import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

getCircularPercentIndicatorWidget(percent, contentText) {
  return CircularPercentIndicator(
    radius: 16.0,
    lineWidth: 3.0,
    percent: percent,
    center: Text(
      contentText,
      style: setTextStyle(9, FontWeight.w500, appColorGreen),),
    progressColor: appColorGreen,
    backgroundColor: const Color.fromRGBO(155, 155, 155, 1),
  );
}