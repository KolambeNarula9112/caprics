import 'dart:convert';

import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DownloadedFlashcardProvider extends ChangeNotifier {
  List<FlashcardSetModel> downloadedFlashcards = [];

  getDownloadedFlashcards() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.get(Constants.downloadedFlashcardsKey) != null) {
      String documents = sharedPreferences.getString(Constants.downloadedFlashcardsKey)! ;
      downloadedFlashcards = List.from(jsonDecode(documents)).map((e) => FlashcardSetModel.fromJSON(e)).toList();
      notifyListeners();
    }
  }

}