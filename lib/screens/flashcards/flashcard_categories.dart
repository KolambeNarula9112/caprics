import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/app_bar_widgets.dart';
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
      // flashcardProvider.setFlashcardCategory(null);
      // flashcardProvider.setFlashcardSets(null);

      // if (flashcardProvider.flashcardCategories == null || flashcardProvider.flashcardCategories!.isEmpty){
      //   flashcardProvider.fetchFlashcardCategories();
      // }
      // if (flashcardProvider.flashcardSets == null || flashcardProvider.flashcardSets!.isEmpty){
      //   flashcardProvider.fetchFlashcardSets();
      // }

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
      const Center(child: CircularProgressIndicator())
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
          // Center(child: Text('${provider.data!.length} Data fetched')),
          // ElevatedButton(
          //   onPressed: (){
          //     print(provider.catSets);
          //     print(provider.flashcardCategories?.length);
          //     print(provider.flashcardSets?.length);
          //   },
          //   child: Text('print'),
          // ),
          SizedBox(
            height: 70,
            child:
            ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                scrollDirection: Axis.horizontal,
                itemCount: provider.flashcardCategories!.length,
                itemBuilder:(context, index){
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: GestureDetector(
                      onTap: (){
                        debugPrint(provider.flashcardCategories![index].id);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FlashcardCategoryContent(flashcardCategoryId: provider.flashcardCategories![index].id,)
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
                                provider.flashcardCategories![index].color1,
                                provider.flashcardCategories![index].color2,
                              ],
                            ),
                          ),
                          clipBehavior: Clip.hardEdge,
                          alignment: Alignment.center,
                          child: Text(
                            provider.flashcardCategories![index].name,
                            style: const TextStyle(
                              fontSize : 10,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }
            ),
          ),
          Expanded(
            child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.only(left:20, right: 20, bottom: 30),
                itemCount: provider.catSets.length,
                itemBuilder: (context, categoryIndex){
                  // List<FlashcardSetModel> fsets = provider.fsetForCat(provider.flashcardCategories![categoryIndex].id);
                  String catId = provider.catSets.keys.toList()[categoryIndex];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            provider.flashcardCategories![categoryIndex].catName,
                            style: const TextStyle(
                                fontSize:14,
                                fontWeight: FontWeight.w600
                            ),
                          ),
                          TextButton(
                            onPressed: (){
                              debugPrint('View All FlashcardSets for Category : ${provider.flashcardCategories![categoryIndex].name}');
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //         builder: (context) => FlashcardCategoryContent(flashcardCategoryId: provider.flashcardCategories![categoryIndex].id,)
                              //     )
                              // );
                            },
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      if (provider.catSets[catId]!.isEmpty)
                        const Text('No Flashcard Sets Available for this Category!')
                      else
                        SizedBox(
                          height: 120,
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

      /*

      provider.hasFlashcardCategoryError
          ?
      Center(child: Text(provider.flashcardCategoryError!),)
          :
      provider.flashcardCategories == null
          ?
      const Center(child: CircularProgressIndicator())
          :
      provider.flashcardCategories!.isEmpty
          ?
      const Center(
        child: Text('No Flashcard Categories found'),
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
              itemCount: provider.flashcardCategories!.length,
              itemBuilder:(context, index){
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: (){
                      debugPrint(provider.flashcardCategories![index].name);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FlashcardCategoryContent(flashcardCategoryId: provider.flashcardCategories![index].id,)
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
                              provider.flashcardCategories![index].color1,
                              provider.flashcardCategories![index].color2,
                            ],
                          ),
                        ),
                        clipBehavior: Clip.hardEdge,
                        alignment: Alignment.center,
                        child: Text(
                          provider.flashcardCategories![index].name,
                          style: const TextStyle(
                            fontSize : 10,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }
            ),
          ),
          provider.hasFlashcardSetError
              ?
          Center(child: Text(provider.flashcardSetError!),)
              :
          provider.flashcardSets == null
              ?
          const Center(child: CircularProgressIndicator())
              :
          provider.flashcardSets!.isEmpty
              ?
          const Center(
            child: Text('No Flashcard Sets found'),
          )
              :
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(left:20, right: 20, bottom: 30),
              itemCount: provider.flashcardCategories!.length,
              itemBuilder: (context, categoryIndex){
                List<FlashcardSetModel> fsets = provider.fsetForCat(provider.flashcardCategories![categoryIndex].id);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          provider.flashcardCategories![categoryIndex].name,
                          style: const TextStyle(
                            fontSize:14,
                            fontWeight: FontWeight.w600
                          ),
                        ),
                        TextButton(
                          onPressed: (){
                            debugPrint('View All FlashcardSets for Category : ${provider.flashcardCategories![categoryIndex].name}');
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => FlashcardCategoryContent(flashcardCategoryId: provider.flashcardCategories![categoryIndex].id,)
                                )
                            );
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    if (fsets.isEmpty)
                      const Text('No Flashcard Sets Available for this Category!')
                    else
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: fsets.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, setIndex){
                            return FlashcardSetCard(flashcardSetId: fsets[setIndex].id,);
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

      */


    );
  }
}