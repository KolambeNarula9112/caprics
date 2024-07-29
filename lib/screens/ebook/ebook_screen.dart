import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/models/flashcard_and_ebook_category_model.dart';
import 'package:caprics/screens/ebook/category_wise_ebooks.dart';
import 'package:caprics/screens/ebook/ebook_details.dart';
import 'package:caprics/screens/ebook/ebookSeries/ebook_series_details.dart';
import 'package:caprics/services/digitalLibrary/eBooks/get_ebook.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/download_ebook_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/common_drawer.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EbookScreens extends StatefulWidget {
  const EbookScreens({super.key});

  @override
  State<EbookScreens> createState() => _EbookScreensState();
}

class _EbookScreensState extends State<EbookScreens> {


  List<bool> contentCategorySelected = [];
  bool  ebooksDataFetched = false, failedToFetch = false;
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

  ];
  List<AssignedEbooks> assignedEbooks = [];
  List<Ebook> ebooks = [];
  List<EbookSeries> ebookSeries = [];
  List<String> uniqueCategoryIds = [];
  List<FlashcardAndEbookCategoryModel> categories = [];

  @override
  void initState() {
    super.initState();
    getAssignedEbooks().then((value) {
      for(var assignedEbook in value) {
        for(var ebook in assignedEbook.bundle.ebooks) {
          ebooks.add(ebook);
          if(!uniqueCategoryIds.contains(ebook.categoryId?.id)) {
            uniqueCategoryIds.add(ebook.categoryId!.id);
            categories.add(ebook.categoryId!);
          }
        }
        ebookSeries = [...ebookSeries, ...assignedEbook.bundle.ebookSeries];
      }
      ebooksDataFetched = true;
      setState(() {});
    }).onError((error, stackTrace) {
      failedToFetch = true;
      ebooksDataFetched = true;
      setState(() {});
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getMenuSideAppBar(context,'E-book',more: true,moreFunction: moreFunction,search: true,searchFunction: searchFunctions),
      drawer: const CommonDrawer(),
      body: SafeArea(
        child: ebooksDataFetched?
        (failedToFetch?
        Center(
          child: Text('Failed to fetch ebooks!', style: setTextStyle(22, FontWeight.w500),),
        ):
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            child: Column(
              children: [
                SizedBox(
                  height: 75,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemExtent: 75,
                    itemBuilder: (context, index) {
                      final currentCategory = categories[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: GestureDetector(
                            onTap: () {
                              List<Ebook> categoryBooks = [];
                              for(var e in ebooks) {
                                if(e.categoryId?.id == currentCategory.id) {
                                  categoryBooks.add(e);
                                }
                              }
                              debugPrint('length of ${categoryBooks.length}');
                              nextScreen(context, CategoryWiseEbooks(category: currentCategory, ebooks: categoryBooks));
                            },
                            child: CustomPaint(
                              painter: CategorySelectorPainter(color: appColorYellow),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: Center(
                                    child: Text(
                                        currentCategory.categoryName,
                                        style: setTextStyle(10, FontWeight.w700, Colors.white),
                                        textAlign: TextAlign.center
                                    )
                                ),
                              ),
                            )
                        ),
                      );
                    },
                  ),
                ),
                vGap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Continue Reading',
                      style: setTextStyle(18, FontWeight.w600),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: setTextStyle(13, FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                vGap(10),
                SizedBox(
                  height: 200,
                  child: GridView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: continueReading.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.2
                      ),
                      itemBuilder: (context, index) {
                        final continueListItem = continueReading[index];
                        return GestureDetector(
                          onTap: () {
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(0.0),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.asset(
                                          continueListItem['image'],
                                          fit: BoxFit.cover,
                                        ),

                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              vGap(5),
                              Text(continueListItem['tittle'],style: setTextStyle(10, FontWeight.w500,),overflow: TextOverflow.ellipsis,),
                              vGap(2),
                              Text(continueListItem['dec'],style: setTextStyle(8, FontWeight.w600,appColorYellow),),
                              // Padding(
                              //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              //     child: Column(
                              //         crossAxisAlignment:
                              //         CrossAxisAlignment.start,
                              //         children: [
                              //           Row(
                              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //             children: [
                              //               Flexible(child: Text(courses[index].name, maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                              //               if(!Constants.prod)
                              //                 DownloadButton(
                              //                     courseId: courses[index].id,
                              //                     gradeName: getGradeName(courses[index].gradeId.id),
                              //                     subjectName: getSchoolAdminSubjectName(courses[index].subjectId.id),
                              //                     subjectColorCode: courses[index].subjectId.colorCode,
                              //                     courseCategory: getCourseCategoryObject(courses[index].courseCategoryId),
                              //                     topicDurationAliases: getTopicAliases(courses[index].courseCategoryId)
                              //                 )
                              //             ],
                              //           ),
                              //           const SizedBox(height: 5),
                              //           Container(
                              //             decoration: BoxDecoration(
                              //                 borderRadius: BorderRadius.circular(26),
                              //                 color: getColorFromHexString(courses[index].subjectId.colorCode)
                              //             ),
                              //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              //             child: Text(getSchoolAdminSubjectName(courses[index].subjectId.id), style: setTextStyle(10, FontWeight.w500),),
                              //           ),
                              //           const SizedBox(height: 10,),
                              //           Row(
                              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               courses[index].durationValue > 0?
                              //               Row(
                              //                 children: [
                              //                   SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                              //                   const SizedBox(width: 5,),
                              //                   Text('${courses[index].durationValue} ${courses[index].durationUnit}', style: setTextStyle(12, FontWeight.w400)),
                              //                 ],
                              //               ):
                              //               const SizedBox(),
                              //               getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
                              //             ],
                              //           ),
                              //         ]
                              //     )
                              // ),
                            ],
                          ),
                        );
                      }
                  ),
                ),
                vGap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Academic Ebook',
                      style: setTextStyle(18, FontWeight.w600),
                    ),
                    // InkWell(
                    //   onTap: () {},
                    //   child: Text(
                    //     'View all',
                    //     style: setTextStyle(13, FontWeight.w500),
                    //   ),
                    // ),
                  ],
                ),
                vGap(10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 15,
                    children: ebooks.map((eBook) {
                      return eBook.includeInAcademic?
                      GestureDetector(
                        onTap: () {
                          nextScreen(context,EbookDetails(ebook: eBook));
                        },
                        child: SizedBox(
                          width: 165,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                    width: 165,
                                    height: 160,
                                    child: Image.network(eBook.coverImage, fit: BoxFit.cover)
                                ),
                              ),
                              Row(
                                children: [
                                  Text(eBook.title, style: setTextStyle(12, FontWeight.w500,)),
                                ],
                              ),
                              Row(
                                children: eBook.author.map((e) => Text(e,style: setTextStyle(10, FontWeight.w600,appColorYellow))).toList(),
                              )
                            ],
                          ),
                        ),
                      ) :
                      const SizedBox.shrink();

                    }).toList(),
                  ),
                ),
                vGap(20),
                SizedBox(
                  width: double.maxFinite,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: categories.map((category) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                              category.categoryName.split(' ').map((e) => ('${e[0].toUpperCase()}${e.substring(1)} ')).join(),
                              style: setTextStyle(18, FontWeight.w600)
                          ),
                          vGap(10),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Wrap(
                              spacing: 10,
                              children: [
                                for(var ebook in ebooks)
                                  if(ebook.categoryId?.id == category.id)
                                    GestureDetector(
                                      onTap: () {
                                        nextScreen(context,EbookDetails(ebook: ebook));
                                      },
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(10),
                                            child: SizedBox(
                                              width: 165,
                                              height: 170,
                                              child: Image.network(ebook.coverImage, fit: BoxFit.cover)
                                            ),
                                          ),
                                          Container(
                                            width: 165,
                                            padding: const EdgeInsets.symmetric(vertical: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Flexible(
                                                    child: Text(
                                                        ebook.title,
                                                        style:
                                                        setTextStyle(12, FontWeight.w500,)
                                                    )
                                                ),
                                                DownloadEbookButton(ebook: ebook)
                                              ],
                                            ),
                                          ),
                                          Row(
                                            children: ebook.author.map((e) => Text(e,style: setTextStyle(10, FontWeight.w600,appColorYellow))).toList(),
                                          )
                                        ],
                                      ),
                                    )
                              ],
                            ),
                          ),
                          vGap(10),
                        ],
                      );
                    }).toList(),
                  ),
                ),
                vGap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'E-book Series',
                      style: setTextStyle(18, FontWeight.w600),
                    ),
                    // InkWell(
                    //   onTap: () {},
                    //   child: Text(
                    //     'View all',
                    //     style: setTextStyle(13, FontWeight.w500),
                    //   ),
                    // ),
                  ],
                ),
                vGap(10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Wrap(
                    spacing: 10,
                    children: [
                      for(var ebookSeries in ebookSeries)
                          GestureDetector(
                            onTap: () {
                              nextScreen(context, EbookSeriesDetails(ebookSeries: ebookSeries, ebooks: ebooks));
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: SizedBox(
                                      width: 165,
                                      height: 170,
                                      child: Image.network(ebookSeries.thumbnailUrl, fit: BoxFit.cover)
                                  ),
                                ),
                                Text(ebookSeries.name, style: setTextStyle(12, FontWeight.w500,)),
                                // Row(
                                //   children: ebook.author.map((e) => Text(e,style: setTextStyle(10, FontWeight.w600,appColorYellow))).toList(),
                                // )
                              ],
                            ),
                          )
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        ):
        Center(child: getCircularProgressIndicator()),
      ),
    );
  }
  moreFunction(){

  }
  searchFunctions(){

  }

  //
  // Widget bodyWithReturnArgs() {
  //   return SafeArea(
  //     child: ListView.builder(
  //         shrinkWrap: true,
  //         physics: const NeverScrollableScrollPhysics(),
  //         itemCount: drawerItem.length,
  //         itemBuilder: (context, index) {
  //           final item = drawerItem[index];
  //           return InkWell(
  //             onTap: () {
  //               switch (index) {
  //                 case 0:
  //                   nextScreen(context,const EbookBookMark());
  //                   break;
  //                 case 1:
  //                   nextScreen(context,const EbookHighLights());
  //                   break;
  //                 case 2:
  //                   nextScreen(context,const EbookDictionary());
  //                   break;
  //                 case 3:
  //
  //                   break;
  //                 case 4:
  //
  //                   break;
  //                 case 5:
  //                   nextScreen(context,const EbookReadingLog());
  //                   break;
  //                 case 6:
  //
  //                   break;
  //                 case 7:
  //
  //                   break;
  //
  //
  //               }
  //             },
  //             child: SizedBox(
  //                 height: 60,
  //                 child: Padding(
  //                   padding: const EdgeInsets.only(left: 15, right: 10),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       Row(
  //                         children: [
  //                           Image.asset(
  //                             item['image'],
  //                             height: 25,
  //                           ),
  //                           const SizedBox(width: 30,),
  //                           Text(item['item_name'],
  //                             style: setTextStyle(16, FontWeight.w500),),
  //                         ],
  //                       ),
  //                       Icon(
  //                         Icons.chevron_right,
  //                         color: appColorBlack,
  //                       )
  //                     ],
  //                   ),
  //                 )),
  //           );
  //         }),
  //   );
  // }
}