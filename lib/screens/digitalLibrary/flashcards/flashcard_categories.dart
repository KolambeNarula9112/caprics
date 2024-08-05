import 'package:caprics/models/flashcard_and_ebook_category_model.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'flashcard_category_content.dart';
import 'flashcard_set_card.dart';

class FlashcardCategoriesScreen extends StatefulWidget {
  const FlashcardCategoriesScreen({Key? key}) : super(key: key);

  @override
  State<FlashcardCategoriesScreen> createState() => _FlashcardCategoriesScreenState();
}

class _FlashcardCategoriesScreenState extends State<FlashcardCategoriesScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final flashcardProvider = context.read<FlashcardProvider>();
      if (flashcardProvider.data == null || flashcardProvider.data!.isEmpty){
        flashcardProvider.fetchAssignedFlashcardData();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FlashcardProvider>();
    return Scaffold(
      appBar: getBackButtonAppBar(context, 'Flashcards'),
      body: provider.hasFlashcardDataError
          ?
      Center(child: Text(provider.flashcardDataError!),)
          :
      provider.data == null
          ?
      Center(child: getCircularProgressIndicator())
          :
      provider.data!.isEmpty
          ?
      const Center(
        child: Text('No Assigned Flashcards found !!!'),
      )
          :
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 70,
            child:
            ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                scrollDirection: Axis.horizontal,
                itemCount: provider.catSets.length,
                itemBuilder:(context, index){
                  FlashcardAndEbookCategoryModel? flashcardCat = provider.getCat(provider.catSets.keys.toList()[index]);
                  if(flashcardCat != null){
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: (){
                          debugPrint(flashcardCat.id);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FlashcardCategoryContent(flashcardCategoryId: flashcardCat.id,)
                              )
                          );
                        },
                        child: ClipPath(
                          clipper: FlashcardCategoryShapeClipper(),
                          child: Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  flashcardCat.color1,
                                  flashcardCat.color2,
                                ],
                              ),
                            ),
                            clipBehavior: Clip.hardEdge,
                            alignment: Alignment.center,
                            child: Text(
                              flashcardCat.catName,
                              style: const TextStyle(
                                fontSize : 10,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  } else {
                    return const Text('Flashcard Category Data not Found!');
                  }

                }
            ),
          ),
          Expanded(
            child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.only(left:20, right: 20, bottom: 30),
                itemCount: provider.catSets.length,
                itemBuilder: (context, categoryIndex){
                  String catId = provider.catSets.keys.toList()[categoryIndex];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            provider.getCat(catId)?.catName??'Category Name',
                            style: const TextStyle(
                                fontSize:14,
                                fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextButton(
                            onPressed: (){
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => FlashcardCategoryContent(flashcardCategoryId: catId,)
                                  )
                              );
                            },
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      if (provider.catSets[catId]!.isEmpty)
                        const Text('No Flashcard Sets Available for this Category!')
                      else
                        SizedBox(
                          height: 145,
                          child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: provider.catSets[catId]!.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, setIndex){
                                return FlashcardSetCard(
                                  flashcardSetId: provider.catSets[catId]![setIndex],
                                );
                              }
                          ),
                        ),
                    ],
                  );
                }
            ),
          ),
        ],
      ),
    );
  }
}