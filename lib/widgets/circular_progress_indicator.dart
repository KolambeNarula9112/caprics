import 'package:caprics/colors/colors.dart';
import 'package:flutter/material.dart';

Widget getCircularProgressIndicator({width = 4, color}) {
  return CircularProgressIndicator(color: color ?? appColorYellow, strokeWidth: width.toDouble());
}