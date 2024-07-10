import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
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
  Widget build(BuildContext context) {
    final provider = context.watch<FlashcardProvider>();
    String catName = provider.getCat(widget.flashcardCategoryId)?.catName??'Category Name';

    if (!provider.catSets.containsKey(widget.flashcardCategoryId)
        || provider.catSets[widget.flashcardCategoryId] == null
        || provider.catSets[widget.flashcardCategoryId]!.isEmpty)
    {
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
          itemCount: provider.catSets[widget.flashcardCategoryId]!.length,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index){
            return FlashcardSetCard(flashcardSetId: provider.catSets[widget.flashcardCategoryId]![index],);
          }
      )
    );
  }
}
