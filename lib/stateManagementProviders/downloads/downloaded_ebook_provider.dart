import 'dart:convert';

import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DownloadedEbookProvider extends ChangeNotifier {
  List<Ebook> downloadedEbooks = [];

  getDownloadedEbooks() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.get(Constants.downloadedEbooksKey) != null) {
      String documents = sharedPreferences.getString(Constants.downloadedEbooksKey)! ;
      downloadedEbooks = List.from(jsonDecode(documents)).map((e) => Ebook.fromJson(e)).toList();
      notifyListeners();
    }
  }
}