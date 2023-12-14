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

getSkillsBgColor(index) {
  Color color = Colors.black;
  switch(index%3) {
    case 0: color = const Color.fromRGBO(255, 231, 247, 1);
    break;
    case 1: color = const Color.fromRGBO(238, 231, 255, 1);
    break;
    case 2: color = const Color.fromRGBO(255, 231, 229, 1);
    break;
  }
  return color;
}

getSkillsIconBgColor(index) {
  Color color = Colors.black;
  switch(index%3) {
    case 0: color = const Color.fromRGBO(255, 211, 241, 1);
    break;
    case 1: color = const Color.fromRGBO(212, 194, 255, 1);
    break;
    case 2: color = const Color.fromRGBO(250, 205, 201, 1);
    break;
  }
  return color;
}

getSkillsIconColor(index) {
  Color color = Colors.black;
  switch(index%3) {
    case 0: color = const Color.fromRGBO(255, 0, 174, 1);
    break;
    case 1: color = const Color.fromRGBO(78, 5, 255, 1);
    break;
    case 2: color = const Color.fromRGBO(249, 19, 0, 1);
    break;
  }
  return color;
}

getMethodologyBgColor(index) {
  Color color = Colors.black;
  switch(index%2) {
    case 0: color = const Color.fromRGBO(245, 255, 225, 1);
    break;
    case 1: color = const Color.fromRGBO(217, 254, 255, 1);
    break;
  }
  return color;
}

getMethodologyIconBgColor(index) {
  Color color = Colors.black;
  switch(index%2) {
    case 0: color = const Color.fromRGBO(223, 246, 177, 1);
    break;
    case 1: color = const Color.fromRGBO(180, 253, 255, 1);
    break;
  }
  return color;
}

getMethodologyIconColor(index) {
  Color color = Colors.black;
  switch(index%2) {
    case 0: color = const Color.fromRGBO(116, 173, 1, 1);
    break;
    case 1: color = const Color.fromRGBO(0, 177, 182, 1);
    break;
  }
  return color;
}