import 'dart:convert';
import 'package:caprics/helperFunctions/offlineSync/download_course_data.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadDocumentData(BuildContext context, DashboardContentModel document) async {
  List<DashboardContentModel> downloadedDocuments = [];
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  if(sharedPreferences.get(Constants.downloadedCoursesKey) != null) {
    downloadedDocuments = List.from(jsonDecode(sharedPreferences.getString(Constants.downloadedDocumentsKey)!)).map((e) => DashboardContentModel.fromJson(e)).toList();
  }
  if(document.thumbnail != null) {
    await getFile(document.thumbnail?.fileName ?? '').then((value) {
      document.thumbnail?.fileName = value;
    });
  }
  if(document.document != null) {
    if((document.document!.fileName ?? '').isNotEmpty) {
      await getFile(document.document!.fileName).then((value) {
        document.document!.fileName = value;
      });
    }
  } else {
    await getFile(document.contentUrl).then((value) {
      document.contentUrl = value;
    });
  }
  downloadedDocuments.add(document);
  sharedPreferences.setString(Constants.downloadedDocumentsKey, jsonEncode(downloadedDocuments));

}