import 'package:flutter/material.dart';

void showSnackbar(context, message, {duration = 3}){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), duration: Duration(seconds: duration)));
}