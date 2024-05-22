import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/common_drawer.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EbookReadingLog extends StatefulWidget {
  const EbookReadingLog({super.key});

  @override
  State<EbookReadingLog> createState() => _EbookReadingLogState();
}

class _EbookReadingLogState extends State<EbookReadingLog> {
  List continueReading = [
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/ninga.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/monster.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/ninga.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/monster.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/ninga.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/monster.png",
      'dec': "Ruskin Bond",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getMenuSideAppBar(context,'Reading Log',more: true,moreFunction: moreFunction(),search: true,searchFunction: searchFunctions()),
      //getBackButtonAppBar(context, 'Reading Log', back: true, search: true, searchFunction: searchFunctions, more: true, moreFunction: moreFunction ),
      drawer: const CommonDrawer(),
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
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 8,
                        childAspectRatio: .9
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                                      child: Image.asset(
                                        continueListItem['image'],
                                        fit: BoxFit.cover,
                                      ),

                                    ),
                                  ],
                                ),
                              ),
                              vGap(8),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(continueListItem['tittle'],style: setTextStyle(10, FontWeight.w500,),overflow: TextOverflow.ellipsis,),
                              ),
                              vGap(5),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Row(
                                  children: [
                                    Text(continueListItem['dec'],style: setTextStyle(8, FontWeight.w600,appColorYellow),),
                                    const Spacer(),
                                    Image.asset('assets/profileIcons/calender.png',height: 15,),
                                    hGap(5),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Last read',style: setTextStyle(6, FontWeight.w500,appColorBlack.withOpacity(.60)),),
                                        Text('30.04.2024',style: setTextStyle(7, FontWeight.w500,),),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              vGap(5),
                            ],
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
