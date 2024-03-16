import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

showNotFoundAlertDialog(context, msg, duration) async {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(msg),
          titleTextStyle: setTextStyle(12, FontWeight.w500),
          actionsPadding: const EdgeInsets.only(bottom: 5, right: 5),
          actions: [
            IconButton(
                onPressed: () {
                  popScreen(context);
                },
                icon: Text(
                  'Close',
                  style: setTextStyle(13, FontWeight.w500, appColorBlue),
                )
            )
          ],
        );
      }
  );
  // await Future.delayed(Duration(seconds: duration));
  // popScreen(context);
}