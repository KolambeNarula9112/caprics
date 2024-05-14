import 'package:flutter/material.dart';

Color getColorFromHexString(String? hexString) {
  final buffer = StringBuffer();
  if(hexString == null) {
    return Colors.red;
  }
  hexString = (hexString).substring((hexString).length-6);
  buffer.write("ff");
  buffer.write(hexString);
  Color returnColor = Color(int.parse(buffer.toString(), radix: 16));
  return returnColor;
}