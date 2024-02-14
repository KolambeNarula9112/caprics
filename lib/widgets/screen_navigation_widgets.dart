import 'package:flutter/material.dart';

void popScreen(context) {
  Navigator.pop(context);
}

void nextScreen(context, page) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => page));
}

void nextScreenReplacement(context, page) {
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> page));
}

void nextScreenPushAndRemoveUntil(context, page) {
  Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
      builder: (context) => page), (Route route) => false);
}

void nextScreenPushWithoutAnimation(context, page) {
  Navigator.pushReplacement(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation1, animation2) => page,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    ),
  );
}