import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/download_file.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/screens/digitalLibrary/ebook/bookmarks/ebook_bookmark.dart';
import 'package:caprics/screens/digitalLibrary/ebook/highlights/ebook_high_light.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:vocsy_epub_viewer/epub_viewer.dart';

class EbookDetails extends StatefulWidget {
  final Ebook ebook;
  final bool isDownloaded;
  const EbookDetails({super.key, required this.ebook, this.isDownloaded = false});

  @override
  State<EbookDetails> createState() => _EbookDetailsState();
}

class _EbookDetailsState extends State<EbookDetails> {
  late final Ebook ebook;
  bool isDownloaded = false;

  @override
  void initState() {
    super.initState();
    ebook = widget.ebook;
    isDownloaded = widget.isDownloaded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ebook.title, highlights: true,highlightsFunction: highlightsFunction,bookMark: true,bookMarkFunction: bookMarkFunction),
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
                      onTap: isDownloaded? () async {
                        debugPrint('ebook url ${ebook.ebookUrl}');
                        if(ebook.ebookUrl.isNotEmpty && ebook.ebookUrl.endsWith('.epub')) {
                          VocsyEpub.setConfig(
                            themeColor: Theme.of(context).primaryColor,
                            identifier: "book",
                            scrollDirection: EpubScrollDirection.ALLDIRECTIONS,
                            allowSharing: true,
                            enableTts: true,
                            nightMode: false,
                          );
                          // get current locator
                          VocsyEpub.locatorStream.listen((locator) {
                            debugPrint('LOCATOR: $locator');
                          });
                          VocsyEpub.open(
                            ebook.ebookUrl,
                          );
                        }
                        else {
                          showSnackbar(context, 'Invalid ebook url!');
                        }
                      }: () async {
                        await getFile('ebook.ebookUrl').then((value) async {
                          if(value.isNotEmpty) {
                            String downloadEpubPath = value;
                            try {
                              VocsyEpub.setConfig(
                                themeColor: Theme.of(context).primaryColor,
                                identifier: "book",
                                scrollDirection: EpubScrollDirection.ALLDIRECTIONS,
                                allowSharing: true,
                                enableTts: true,
                                nightMode: false,
                              );
                              // get current locator
                              VocsyEpub.locatorStream.listen((locator) {
                                debugPrint('LOCATOR: $locator');
                              });
                              VocsyEpub.open(
                                downloadEpubPath,
                              );
                            } catch (e) {
                              Exception(PathNotFoundException);
                            }
                          } else {
                            showSnackbar(context, 'Invalid ebook url!');
                          }
                        });
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                            width: 165,
                            height: 170,
                            child: isDownloaded?
                            Image.file(File(ebook.coverImage), fit: BoxFit.cover,):
                            Image.network(ebook.coverImage, fit: BoxFit.cover)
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
                          Text(ebook.title,style: setTextStyle(16, FontWeight.w600),),
                          vGap(8),
                          Flexible(
                            child: ReadMoreText(
                                ebook.description,
                                style: setTextStyle(12.0, FontWeight.w400),
                                trimLines: 2,
                                trimMode: TrimMode.Line,
                                trimCollapsedText: 'more',
                                moreStyle: setTextStyle(12.0, FontWeight.w600),
                                lessStyle: setTextStyle(12.0, FontWeight.w600),
                                trimExpandedText: '...less'
                            ),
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
                        Row(
                          children: [
                            Text('By :',style: setTextStyle(16, FontWeight.w600),),
                            hGap(4),
                            Text(ebook.author[0],style: setTextStyle(16, FontWeight.w600,appColorYellow.withOpacity(.40)),),
                          ],
                        ),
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
                            Text('${ebook.ageRangeId.gt}-${ebook.ageRangeId.lt} \nAge Range',style: setTextStyle(16, FontWeight.w500).copyWith(height: 1.1),),
                            hGap(15),
                            Text('${ebook.includeQuiz? 'Yes': 'No'} \nQuiz',style: setTextStyle(16, FontWeight.w500,).copyWith(height: 1.1)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // vGap(45),
              // Card(
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(1.0),
              //   ),
              //   surfaceTintColor: Colors.white,
              //   color: Colors.white,
              //   elevation: 2,
              //   child: Padding(
              //     padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text('More Like Your Recent Books',style: setTextStyle(12, FontWeight.w500),),
              //         vGap(10),
              //         Text('Lorem ipsum dolor sit amet consectetur. A lectus adipiscing nam diam. '
              //             'Ipsum adipiscing elementum quis habitant. Massa sit malesuada enim et.'
              //             ' Lacinia elit maecenas cursus tempus leo viverra condimentum scelerisque ac.',
              //           style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50)),),
              //         vGap(10),
              //         SizedBox(
              //           height: 150,
              //           child: GridView.builder(
              //               shrinkWrap: true,
              //               scrollDirection: Axis.horizontal,
              //               itemCount: continueReading.length,
              //               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              //                   crossAxisCount: 1,
              //                   crossAxisSpacing: 5,
              //                   mainAxisSpacing: 8,
              //                   childAspectRatio: 1.3
              //               ),
              //               itemBuilder: (context, index) {
              //                 final continueListItem = continueReading[index];
              //                 return GestureDetector(
              //                   onTap: () {
              //                     //nextScreen(context, EbookDetails());
              //                   },
              //                   child: Column(
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     mainAxisSize: MainAxisSize.min,
              //                     children: [
              //                       Flexible(
              //                         child: Stack(
              //                           fit: StackFit.expand,
              //                           children: [
              //                             Padding(
              //                               padding: const EdgeInsets.all(0.0),
              //                               child: ClipRRect(
              //                                 borderRadius: BorderRadius.circular(10),
              //                                 child:  Image.asset(
              //                                   continueListItem['image'],
              //                                   fit: BoxFit.cover,
              //                                 ),
              //                               ),
              //                             ),
              //                           ],
              //                         ),
              //                       ),
              //                       vGap(5),
              //                       Text(continueListItem['tittle'],style: setTextStyle(10, FontWeight.w500,),overflow: TextOverflow.ellipsis,),
              //                       vGap(2),
              //                       Text(continueListItem['dec'],style: setTextStyle(8, FontWeight.w600,appColorYellow),),
              //                       // Padding(
              //                       //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              //                       //     child: Column(
              //                       //         crossAxisAlignment:
              //                       //         CrossAxisAlignment.start,
              //                       //         children: [
              //                       //           Row(
              //                       //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                       //             children: [
              //                       //               Flexible(child: Text(courses[index].name, maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
              //                       //               if(!Constants.prod)
              //                       //                 DownloadButton(
              //                       //                     courseId: courses[index].id,
              //                       //                     gradeName: getGradeName(courses[index].gradeId.id),
              //                       //                     subjectName: getSchoolAdminSubjectName(courses[index].subjectId.id),
              //                       //                     subjectColorCode: courses[index].subjectId.colorCode,
              //                       //                     courseCategory: getCourseCategoryObject(courses[index].courseCategoryId),
              //                       //                     topicDurationAliases: getTopicAliases(courses[index].courseCategoryId)
              //                       //                 )
              //                       //             ],
              //                       //           ),
              //                       //           const SizedBox(height: 5),
              //                       //           Container(
              //                       //             decoration: BoxDecoration(
              //                       //                 borderRadius: BorderRadius.circular(26),
              //                       //                 color: getColorFromHexString(courses[index].subjectId.colorCode)
              //                       //             ),
              //                       //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              //                       //             child: Text(getSchoolAdminSubjectName(courses[index].subjectId.id), style: setTextStyle(10, FontWeight.w500),),
              //                       //           ),
              //                       //           const SizedBox(height: 10,),
              //                       //           Row(
              //                       //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                       //             crossAxisAlignment: CrossAxisAlignment.start,
              //                       //             children: [
              //                       //               courses[index].durationValue > 0?
              //                       //               Row(
              //                       //                 children: [
              //                       //                   SvgPicture.asset('assets/icons/duration.svg', height: 18,),
              //                       //                   const SizedBox(width: 5,),
              //                       //                   Text('${courses[index].durationValue} ${courses[index].durationUnit}', style: setTextStyle(12, FontWeight.w400)),
              //                       //                 ],
              //                       //               ):
              //                       //               const SizedBox(),
              //                       //               getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
              //                       //             ],
              //                       //           ),
              //                       //         ]
              //                       //     )
              //                       // ),
              //                     ],
              //                   ),
              //                 );
              //               }
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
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
