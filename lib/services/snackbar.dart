import 'package:flutter/material.dart';

void showSnackbar(context, message){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}