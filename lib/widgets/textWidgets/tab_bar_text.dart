import 'package:flutter/material.dart';

tabBarText(title, tab, currentTab) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
    child: Tab(
      text: title,
    ),
  );
}
