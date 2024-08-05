import 'dart:convert';

import 'package:caprics/helperFunctions/download_file.dart';
import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadFlashcardData(BuildContext context, Map<String, dynamic> flashSetJson) async {

  List<FlashcardSetModel> downloadedFlashcards = [];
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  downloadedFlashcards = List.from(jsonDecode(sharedPreferences.getString(Constants.downloadedFlashcardsKey) ?? "[]") ).map((e) => FlashcardSetModel.fromJSON(e)).toList();

  debugPrint('json data:  $flashSetJson');
  FlashcardSetModel flashcardSet = FlashcardSetModel.fromJSON(flashSetJson);

  await getFile(flashcardSet.thumbnail).then((value) {
    flashcardSet.thumbnail = value;
  });

  for(var flashcard in flashcardSet.flashcards) {
    if(flashcard.front.imageMain != 'NA') {
      await getFile(flashcard.front.imageMain).then((value) => flashcard.front.imageMain = value);
    } else {
      await getFile(context.read<FlashcardProvider>().libraryContent[flashcard.front.contentId]?.document?.fileName ?? '').then((value) => flashcard.front.contentId = value);
    }

    if(flashcard.back != null) {
      if(flashcard.back?.imageMain != 'NA') {
        await getFile(flashcard.back?.imageMain).then((value) => flashcard.back?.imageMain = value);
      } else {
        await getFile(context.read<FlashcardProvider>().libraryContent[flashcard.back?.contentId]?.document?.fileName ?? '').then((value) => flashcard.back?.contentId = value);
      }
    }
  }

  downloadedFlashcards.add(flashcardSet);
  sharedPreferences.setString(Constants.downloadedFlashcardsKey, jsonEncode(downloadedFlashcards));
}