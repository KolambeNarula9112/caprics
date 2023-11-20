import 'package:flutter/material.dart';

setTextStyle(fontSize, fontWeight, [fontColor = Colors.black]) {
  TextStyle style = TextStyle(
    fontSize: fontSize.toDouble(),
    fontWeight: fontWeight,
    color: fontColor,
    fontFamily: 'Poppins'
  );
  return style;
}