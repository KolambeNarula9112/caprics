import 'package:caprics/helperFunctions/download_file.dart';
import 'package:caprics/models/flashcard_models.dart';
import 'package:flutter/material.dart';

downloadFlashcardData(BuildContext context, Map<String, dynamic> flashSetJson) async {
  FlashcardSetModel flashcardSet = FlashcardSetModel.fromJSON(flashSetJson);

  await getFile(flashcardSet.thumbnail).then((value) {
    flashcardSet.thumbnail = value;
  });

  for(var flashcard in flashcardSet.flashcards) {
    if(flashcard.front.imageMain != 'NA') {
      await getFile(flashcard.front.imageMain).then((value) => flashcard.front.imageMain = value);
    } else {

    }
  }

}