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

  bool? cardFound;
  FlashcardSetModel? flashcardSet;
  String? error;

  fetchFlashcardSet(){
    try {
      flashcardSet =
          context.read<FlashcardProvider>().getSet(widget.flashcardSetId);
      setState(() {
        cardFound = true;
      });
    } catch(e){
      error = e.toString();
      setState(() {
        cardFound = false;
      });
    }
  }

  @override
  void initState() {
    fetchFlashcardSet();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    // final flashcardSetProvider = context.select<FlashcardProvider, FlashcardSetModel?>((provider) {
    //   if (provider.flashcardCategories == null || provider.flashcardCategories!.isEmpty){
    //     return null;
    //   }
    //   if (provider.flashcardSets!.any((flashcardSet) => flashcardSet.id == widget.flashcardSetId)){
    //     return provider.flashcardSets!.firstWhere((flashcardSet) {
    //       return flashcardSet.id == widget.flashcardSetId;
    //     });
    //   }
    //   return null;
    // });
    //
    // if (flashcardSetProvider == null){
    //   return Container(
    //     height: 120,
    //     width: 100,
    //     margin: const EdgeInsets.only(right: 10),
    //     padding: const EdgeInsets.all(10),
    //     decoration: BoxDecoration(
    //       borderRadius: const BorderRadius.all(Radius.circular(12)),
    //       color: appColorOrange
    //     ),
    //     alignment: Alignment.center,
    //     child: const Text('Flashcard Set not found!'),
    //   );
    // }

    if(error != null){
      return Container(height: 120,
        width: 100,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            color: appColorOrange
        ),
        alignment: Alignment.center,
        child: Text(error!),
      );
    }
    if (cardFound == null){
      return Container(
          height: 120,
          width: 100,
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: appColorOrange,
          ),
          alignment: Alignment.center,
          child: const Center(
              child: CircularProgressIndicator()
          )
      );
    }
    if (!cardFound!){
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

    if (cardFound! && error == null && flashcardSet != null){
      return GestureDetector(
        onTap: (){
          final provider = context.read<FlashcardProvider>();
          provider.initFlipped(flashcardSet!.flashcards.length);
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
            color: flashcardSet!.classId.color,
          ),
          child: Column(
            children: [
              if (flashcardSet!.thumbnail != 'NA')
                Image.network(
                  flashcardSet!.thumbnail,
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
                flashcardSet!.title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5,),
              Text(
                flashcardSet!.description,
                style: const TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      );
    }

    return Container(
        height: 120,
        width: 100,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: appColorOrange,
        ),
        alignment: Alignment.center,
        child: const Center(
            child: Text(
              'Something went wrong',
            )
        )
    );


  }
}