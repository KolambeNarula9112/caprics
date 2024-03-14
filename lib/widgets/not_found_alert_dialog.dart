import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

showNotFoundAlertDialog(context, msg, duration) async {
  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(msg),
          titleTextStyle: setTextStyle(12, FontWeight.w500),
        );
      }
  );
  await Future.delayed(Duration(seconds: duration));
  popScreen(context);
}