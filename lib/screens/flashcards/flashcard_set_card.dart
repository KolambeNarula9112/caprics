import 'package:caprics/screens/flashcards/flashcard_set_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/models/flashcard_models.dart';
import '../../colors/colors.dart';

class FlashcardSetCard extends StatefulWidget {
  const FlashcardSetCard({Key? key, required this.flashcardSetId}) : super(key: key);
  final String flashcardSetId;

  @override
  State<FlashcardSetCard> createState() => _FlashcardSetCardState();
}

class _FlashcardSetCardState extends State<FlashcardSetCard> {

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

    if (flashcardSetProvider == null){
      return Container(
        height: 120,
        width: 100,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: appColorOrange
        ),
        alignment: Alignment.center,
        child: const Text('Flashcard Set not found!'),
      );
    }

    return GestureDetector(
      onTap: (){
        final provider = context.read<FlashcardProvider>();
        provider.initFlipped(flashcardSetProvider.flashcards.length);
        if (provider.isFlipped.isNotEmpty){
          context.read<FlashcardProvider>().setFlashcardIndex(0);
        }
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FlashcardSetContentScreen(
            flashcardSetId: widget.flashcardSetId,
          ))
        );
      },
      child: Container(
        height: 120,
        width: 100,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: flashcardSetProvider.classId.color,
        ),
        child: Column(
          children: [
            if (flashcardSetProvider.thumbnail != 'NA')
              Image.network(
                flashcardSetProvider.thumbnail,
                height: 60,
                width: 80,
                fit: BoxFit.fitHeight,
                errorBuilder: (context, object, stackTrace){
                  return const FlutterLogo(size: 60,);
                },
              )
            else
              Icon(Icons.account_balance, color: appColorGreen, size: 50,),
            const Spacer(),
            Text(
              flashcardSetProvider.title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 5,),
            Text(
              flashcardSetProvider.description,
              style: const TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}