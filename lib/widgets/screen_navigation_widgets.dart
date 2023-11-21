import 'package:flutter/material.dart';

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

void showSnackBar(context, message){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}