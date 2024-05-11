import 'package:flutter/material.dart';

Color getColorFromHexString(String? hexString) {
  final buffer = StringBuffer();
  hexString = (hexString ?? '#FFFFFF').substring((hexString ?? '#FFFFFF').length-6);
  buffer.write("ff");
  // if (hexString.length == 6 || hexString.length == 7) {
  //   buffer.write("ff");
  // }
  // buffer.write(hexString.replaceFirst("#", ""));
  buffer.write(hexString);
  Color returnColor = Color(int.parse(buffer.toString(), radix: 16));
  // debugPrint("Return Color $returnColor");
  return returnColor;
}