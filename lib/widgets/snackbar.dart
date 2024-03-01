import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

void showSnackbar(context, message, {duration = 3}){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message, style: setTextStyle(14, FontWeight.w500, Colors.red),), backgroundColor: Colors.white,duration: Duration(seconds: duration)));
}