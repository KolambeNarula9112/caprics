import 'package:caprics/colors/colors.dart';
import 'package:flutter/material.dart';

getCircularProgressIndicator({width = 4}) {
  return CircularProgressIndicator(color: appColorYellow, strokeWidth: width.toDouble());
}