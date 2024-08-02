import 'dart:convert';

import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DownloadedDocumentsProvider extends ChangeNotifier {
  List<DashboardContentModel> downloadedDocuments = [];

  getDownloadedDocuments() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.get(Constants.downloadedDocumentsKey) != null) {
      String documents = sharedPreferences.getString(Constants.downloadedDocumentsKey)! ;
      downloadedDocuments = List.from(jsonDecode(documents)).map((e) => DashboardContentModel.fromJson(e)).toList();
      notifyListeners();
    }
  }
}