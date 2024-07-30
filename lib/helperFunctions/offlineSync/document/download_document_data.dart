import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:caprics/helperFunctions/download_file.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadDocumentData(BuildContext context, Map<String, dynamic> doc) async {
  DashboardContentModel document = DashboardContentModel.fromJson(doc);
  List<DashboardContentModel> downloadedDocuments = [];
  int documentStorage = 0;
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  if(sharedPreferences.getString(Constants.downloadedDocumentsKey) != null) {
    downloadedDocuments = List.from(jsonDecode(sharedPreferences.getString(Constants.downloadedDocumentsKey)!)).map((e) => DashboardContentModel.fromJson(e)).toList();
  }
  if(document.thumbnail != null) {
    await getFile(document.thumbnail?.fileName ?? '').then((value) async {
      document.thumbnail?.fileName = value;
      try {
        int len = 0;
        len = await File(value).length();
        documentStorage += len;
      } catch (e) {
        Exception(PathNotFoundException);
      }
    });
  }
  if(document.document != null) {
    if((document.document!.fileName ?? '').isNotEmpty) {
      await getFile(document.document!.fileName).then((value) async {
        document.document!.fileName = value;
        try {
          int len = 0;
          len = await File(value).length();
          documentStorage += len;
        } catch (e) {
          Exception(PathNotFoundException);
        }
      });
    }
  } else {
    await getFile(document.contentUrl).then((value) async {
      document.contentUrl = value;
      try {
        int len = 0;
        len = await File(value).length();
        documentStorage += len;
      } catch (e) {
        Exception(PathNotFoundException);
      }
    });
  }
  documentStorage += Uint8List.fromList(utf8.encode(jsonEncode(document.toJson()))).length;
  Constants.totalStorage += documentStorage;
  downloadedDocuments.add(document);
  sharedPreferences.setString(Constants.downloadedDocumentsKey, jsonEncode(downloadedDocuments));
  sharedPreferences.setInt(Constants.totalStorageKey, Constants.totalStorage);
}