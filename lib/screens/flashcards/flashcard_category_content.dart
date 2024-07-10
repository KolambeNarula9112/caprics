import 'package:caprics/models/flashcard_models.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../stateManagementProviders/media/flashcard_provider.dart';
import '../../widgets/app_bar_widgets.dart';
import 'flashcard_set_card.dart';

class FlashcardCategoryContent extends StatefulWidget {
  const FlashcardCategoryContent({Key? key, required this.flashcardCategoryId}) : super(key: key);
  final String flashcardCategoryId;

  @override
  State<FlashcardCategoryContent> createState() => _FlashcardCategoryContentState();
}

class _FlashcardCategoryContentState extends State<FlashcardCategoryContent> {



  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final flashcardProvider = context.read<FlashcardProvider>();
      // if (flashcardProvider.flashcardSets == null || flashcardProvider.flashcardSets!.isEmpty){
      //   flashcardProvider.fetchFlashcardSets();
      // }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FlashcardProvider>();
    String catName = provider.flashcardCategories!.firstWhere((element) => element.id == widget.flashcardCategoryId).name;
    List<FlashcardSetModel> fsets = <FlashcardSetModel>[];

    if (provider.flashcardSets != null) {
      //todo remove
      fsets = provider.fsetForCat(widget.flashcardCategoryId);
    }

    if (fsets.isEmpty){
      return Scaffold(
        appBar: getBackButtonAppBar(context, catName),
        body: const Center(
          child: Text(
            'No Flashcard Sets Found for the Category!!!'
          ),
        )
      );
    }

    return Scaffold(
      appBar: getBackButtonAppBar(context, catName),
      body: GridView.builder(
          itemCount: fsets.length,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index){
            return FlashcardSetCard(flashcardSetId: fsets[index].id,);
          }
      )
    );
  }
}
