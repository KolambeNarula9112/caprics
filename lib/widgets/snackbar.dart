import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

void showSnackbar(context, message, {duration = 3, backgroundColor = Colors.red, textColor = Colors.white}){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        message,
        style: setTextStyle(14, FontWeight.w500, textColor),
      ),
      backgroundColor: backgroundColor,
      duration: Duration(seconds: duration)));
}