import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/models/flashcard_models.dart';
import '../../widgets/app_bar_widgets.dart';

class FlashcardSetContentScreen extends StatefulWidget {
  const FlashcardSetContentScreen({Key? key, required this.flashcardSetId}) : super(key: key);
  final String flashcardSetId;

  @override
  State<FlashcardSetContentScreen> createState() => _FlashcardSetContentScreenState();
}

class _FlashcardSetContentScreenState extends State<FlashcardSetContentScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final flashcardProvider = context.read<FlashcardProvider>();
      if (flashcardProvider.flashcardSets == null || flashcardProvider.flashcardSets!.isEmpty){
        flashcardProvider.fetchFlashcardSets();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final flashcardSetProvider = context.select<FlashcardProvider, FlashcardSetModel?>((provider) {
      if (provider.flashcardCategories == null || provider.flashcardCategories!.isEmpty){
        return null;
      }
      if (provider.flashcardSets!.any((flashcardSet) => flashcardSet.id == widget.flashcardSetId)){
        return provider.flashcardSets!.firstWhere((flashcardSet) {
          return flashcardSet.id == widget.flashcardSetId;
        });
      }
      return null;
    });
    if(flashcardSetProvider == null){
      return const Scaffold(
        body: Center(
          child: Text('Flashcard Set Not Found!!!'),
        ),
      );
    }
    return Scaffold(
      appBar: getBackButtonAppBar(context, flashcardSetProvider.title),
      body: flashcardSetProvider.flashcards.isEmpty
          ?
          const Center(
            child: Text('No FlashCards Available!!!'),
          )
          :
      Column(
        children: [
          Text('${flashcardSetProvider.flashcards.length} Flashcards')

        ],
      ),
    );
  }
}