import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/screens/ebook/bookmarks/ebook_bookmark.dart';
import 'package:caprics/screens/ebook/ebook_preview/ebook_preview.dart';
import 'package:caprics/screens/ebook/highlights/ebook_high_light.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class EbookSeriesDetails extends StatefulWidget {
  final EbookSeries ebookSeries;
  final List<Ebook> ebooks;
  const EbookSeriesDetails({super.key, required this.ebookSeries, required this.ebooks});

  @override
  State<EbookSeriesDetails> createState() => _EbookSeriesDetailsState();
}

class _EbookSeriesDetailsState extends State<EbookSeriesDetails> {
  late final EbookSeries ebookSeries;
  late List<Ebook> ebooks;
  List continueReading = [
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },

  ];

  @override
  void initState() {
    super.initState();
    ebookSeries = widget.ebookSeries;
    ebooks = widget.ebooks;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ebookSeries.name, highlights: true,highlightsFunction: highlightsFunction,bookMark: true,bookMarkFunction: bookMarkFunction),
      body: SafeArea(
        child: SingleChildScrollView(
            child:Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: (){
                          // nextScreen(context, EbookPreview(ebook: ebook));
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                              width: 165,
                              height: 170,
                              child: Image.network(ebookSeries.thumbnailUrl, fit: BoxFit.cover)
                          ),
                        ),
                      ),
                      hGap(10),
                      Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(ebookSeries.name,style: setTextStyle(16, FontWeight.w600),),
                            vGap(8),
                            Flexible(
                              child: ReadMoreText(ebookSeries.description,
                                  style: setTextStyle(12.0, FontWeight.w400),
                                  trimLines: 2,
                                  trimMode: TrimMode.Line,
                                  trimCollapsedText: 'more',
                                  moreStyle: setTextStyle(12.0, FontWeight.w600),
                                  lessStyle: setTextStyle(12.0, FontWeight.w600),
                                  trimExpandedText: '...less'),
                            ),
                            vGap(10),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(left:8,right: 8,top: 7,bottom: 7),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(Radius.circular(15)),
                                      color:appColorYellow.withOpacity(.80)
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Icon(Icons.favorite_outline_rounded,size: 15,),
                                      hGap(5),
                                      Text('Favorite',style: setTextStyle(10, FontWeight.w500),)
                                    ],
                                  ),
                                ),
                                hGap(15),
                                Container(
                                  padding: const EdgeInsets.only(left:8,right: 8,top: 7,bottom: 7),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(Radius.circular(15)),
                                      color:appColorYellow.withOpacity(.80)
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Explore the Series'
                                        ,style: setTextStyle(10, FontWeight.w500),)
                                    ],
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                vGap(20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Card(
                    surfaceTintColor: Colors.white,
                    color: Colors.white,
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('About This Book',style: setTextStyle(16, FontWeight.w600),),
                          vGap(10),
                          // Row(
                          //   children: [
                          //     Text('By :',style: setTextStyle(16, FontWeight.w600),),
                          //     hGap(4),
                          //     Text(ebook.author[0],style: setTextStyle(16, FontWeight.w600,appColorYellow.withOpacity(.40)),),
                          //   ],
                          // ),
                          vGap(10),
                          Row(
                            children: [
                              Text('Illustrated By : ',style: setTextStyle(16, FontWeight.w600),),
                              hGap(4),
                              Text('Ellen Jenny',style: setTextStyle(16, FontWeight.w600,appColorYellow.withOpacity(.40)),),
                            ],
                          ),
                          vGap(10),
                          Row(
                            children: [
                              Text('3-8 \nAge Range',style: setTextStyle(16, FontWeight.w500).copyWith(height: 1.1),),
                              hGap(15),
                              Text('Yes \nQuiz',style: setTextStyle(16, FontWeight.w500,).copyWith(height: 1.1)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                vGap(45),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(1.0),
                  ),
                  surfaceTintColor: Colors.white,
                  color: Colors.white,
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('More Like Your Recent Books',style: setTextStyle(12, FontWeight.w500),),
                        vGap(10),
                        Text('Lorem ipsum dolor sit amet consectetur. A lectus adipiscing nam diam. '
                            'Ipsum adipiscing elementum quis habitant. Massa sit malesuada enim et.'
                            ' Lacinia elit maecenas cursus tempus leo viverra condimentum scelerisque ac.',
                          style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                        vGap(10),
                        SizedBox(
                          height: 150,
                          child: GridView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount: continueReading.length,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                  crossAxisSpacing: 5,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 1.3
                              ),
                              itemBuilder: (context, index) {
                                final continueListItem = continueReading[index];
                                return GestureDetector(
                                  onTap: () {
                                    //nextScreen(context, EbookDetails());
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
                                                child:  Image.asset(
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
                      ],
                    ),
                  ),
                ),
              ],
            )
        ),
      ),
    );
  }

  highlightsFunction(){
    nextScreen(context, const EbookHighLights());
  }
  bookMarkFunction(){
    nextScreen(context, const EbookBookMark());
  }
}
