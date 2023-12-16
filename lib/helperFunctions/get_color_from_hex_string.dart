import 'package:flutter/material.dart';

Color getColorFromHexString(hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) {
    buffer.write("ff");
  }
  buffer.write(hexString.replaceFirst("#", ""));
  Color returnColor = Color(int.parse(buffer.toString(), radix: 16));
  // debugPrint("Return Color $returnColor");
  return returnColor;
}