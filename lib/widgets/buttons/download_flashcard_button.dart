import 'package:caprics/helperFunctions/offlineSync/flashcard/download_flashcard_data.dart';
import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:flutter/material.dart';

class DownloadFlashcardButton extends StatefulWidget {
  final FlashcardSetModel flashcardSetModel;
  const DownloadFlashcardButton({super.key, required this.flashcardSetModel});

  @override
  State<DownloadFlashcardButton> createState() => _DownloadFlashcardButtonState();
}

class _DownloadFlashcardButtonState extends State<DownloadFlashcardButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
        visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
        padding: EdgeInsets.zero,
        onPressed: (){
          downloadFlashcardData(context, widget.flashcardSetModel.toJson());
        },
        icon: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.withOpacity(0.3)
            ),
            padding: const EdgeInsets.all(6),
            alignment: Alignment.center,
            child: false?
            SizedBox(
                height: 20,
                width: 20,
                child: getCircularProgressIndicator()
            ):
            (false?
            const Icon(Icons.check, color: Colors.white, size: 18)  :
            const Icon(Icons.download_sharp, color: Colors.white, size: 18)
            )
        )
    );
  }
}
