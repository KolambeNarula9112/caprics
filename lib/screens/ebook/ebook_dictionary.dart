import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EbookDictionary extends StatefulWidget {
  const EbookDictionary({super.key});

  @override
  State<EbookDictionary> createState() => _EbookDictionaryState();
}

class _EbookDictionaryState extends State<EbookDictionary> {
  List continueReading = [
    {
      'tittle': "Lorem ipsum",
    },
    {
      'tittle': "Lorem ipsum",
    },
    {
      'tittle': "Lorem ipsum",
    },
    {
      'tittle': "Lorem ipsum",
    },
    {
      'tittle': "Lorem ipsum",
    },
    {
      'tittle': "Lorem ipsum",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Dictionary', back: true, search: true, searchFunction: searchFunctions, more: true, moreFunction: moreFunction ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    itemCount: continueReading.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 8,
                        childAspectRatio:5.2
                    ),
                    itemBuilder: (context, index) {
                      final continueListItem = continueReading[index];
                      return GestureDetector(
                        onTap: () {
                          //  nextScreen(context, EbookDetails(imagePath: continueListItem['image'],));
                        },
                        child: Card(
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(continueListItem['tittle'],style: setTextStyle(12, FontWeight.w600,),overflow: TextOverflow.ellipsis,),
                                Image.asset('assets/sideBarIcons/selected_bookmark.png',height: 20,)
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                ),

              ],
            ),
          ),
        ),
      ),

    );
  }
  moreFunction(){

  }
  searchFunctions(){

  }
}
