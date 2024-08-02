import 'dart:convert';
import 'package:caprics/helperFunctions/download_file.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadEbookData(BuildContext context, Map<String, dynamic> ebookJson) async {
  List<Ebook> downloadedEbooks = [];
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  downloadedEbooks = List.from(jsonDecode(sharedPreferences.getString(Constants.downloadedEbooksKey) ?? "[]") ).map((e) => Ebook.fromJson(e)).toList();

  Ebook ebook = Ebook.fromJson(ebookJson);
  await getFile(ebook.coverImage).then((value) {
    ebook.coverImage = value;
  });

  await getFile(ebook.ebookUrl).then((value) {
    ebook.ebookUrl = value;
  });
  ebook.toJson();
  downloadedEbooks.add(ebook);
  sharedPreferences.setString(Constants.downloadedEbooksKey, jsonEncode(downloadedEbooks));
}