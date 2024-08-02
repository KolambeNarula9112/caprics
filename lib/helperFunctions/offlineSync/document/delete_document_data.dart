import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_documents_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

deleteDocumentData(BuildContext context, DashboardContentModel document) async {
  Constants.totalStorage -= Uint8List.fromList(utf8.encode(jsonEncode(document.toJson()))).length;
  if(document.thumbnail != null) {
    int len = 0;
    try{
      len = await File(document.thumbnail!.fileName!).length();
      Constants.totalStorage -= len;
    } catch (e) {
      Exception(PathNotFoundException);
    }
    await File(document.thumbnail!.fileName!).delete();
  }
  if(document.document != null) {
    int len = 0;
    try {
      len = await File(document.document!.fileName!).length();
      Constants.totalStorage -= len;
    } catch(e) {
      Exception(PathNotFoundException);
    }
    await File(document.document!.fileName!).delete();
  } else {
    int len = 0;
    try {
      len = await File(document.contentUrl!).length();
      Constants.totalStorage -= len;
    } catch (e) {
      Exception(PathNotFoundException);
    }
    await File(document.contentUrl!).delete();
  }

  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  String documents = sharedPreferences.getString(Constants.downloadedDocumentsKey)!;
  List<DashboardContentModel> downloadedDocuments = List.from(jsonDecode(documents)).map((e) => DashboardContentModel.fromJson(e)).toList();
  downloadedDocuments.removeWhere((element) => element.id == document.id);
  Constants.downloadedContent.removeWhere((element) => element == document.id);
  sharedPreferences.setString(Constants.downloadedDocumentsKey, jsonEncode(downloadedDocuments));
  sharedPreferences.setInt(Constants.totalStorageKey, Constants.totalStorage);
  Provider.of<DownloadedDocumentsProvider>(context, listen: false).getDownloadedDocuments();
  debugPrint('### after delete: ${downloadedDocuments.length}');
}