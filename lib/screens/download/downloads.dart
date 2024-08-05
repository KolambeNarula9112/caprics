import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/offlineSync/course/delete_course_data.dart';
import 'package:caprics/helperFunctions/offlineSync/document/delete_document_data.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/screens/digitalLibrary/view_content.dart';
import 'package:caprics/screens/download/course/downloaded_course_details.dart';
import 'package:caprics/screens/digitalLibrary/ebook/ebook_details.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_documents_provider.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_ebook_provider.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_flashcard_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Downloads extends StatefulWidget {
  const Downloads({super.key});

  @override
  State<Downloads> createState() => _DownloadsState();
}

class _DownloadsState extends State<Downloads> {

  List<DownloadedCourse> downloadedCourses = [];
  List<DashboardContentModel> downloadedDocuments = [];
  List<Ebook> downloadedEbooks = [];
  List<FlashcardSetModel> downloadedFlashcards = [];

  @override
  void initState() {
    super.initState();
    Provider.of<DownloadedCoursesProvider>(context, listen: false).getDownloadedCourses();
    Provider.of<DownloadedDocumentsProvider>(context, listen: false).getDownloadedDocuments();
    Provider.of<DownloadedEbookProvider>(context, listen: false).getDownloadedEbooks();
    Provider.of<DownloadedFlashcardProvider>(context, listen: false).getDownloadedFlashcards();
  }

  getDownloadedCourses() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // if(sharedPreferences.get(Constants.downloadedCoursesKey) != null) {
    //   String courses = sharedPreferences.getString(Constants.downloadedCoursesKey)!;
    //   downloadedCourses = List.from(jsonDecode(courses)).map((e) => DownloadedCourse.fromJson(e)).toList();
    // }
    if(sharedPreferences.get(Constants.downloadedDocumentsKey) != null) {
      String documents = sharedPreferences.getString(Constants.downloadedDocumentsKey)! ;
      downloadedDocuments = List.from(jsonDecode(documents)).map((e) => DashboardContentModel.fromJson(e)).toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Downloads'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<DownloadedCoursesProvider>(
                  builder: (context, value, child) {
                    downloadedCourses = value.downloadedCourses;
                    return downloadedCourses.isNotEmpty? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Courses', style: setTextStyle(20, FontWeight.w600)),
                            Text('View all', style: setTextStyle(12, FontWeight.w500)),
                          ],
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                              spacing: 10,
                              children: downloadedCourses.map((course) => Column(
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width*0.6,
                                    child: GestureDetector(
                                      onTap: () {
                                        nextScreen(context, DownloadedCourseDetails(downloadedCourse: course));
                                      },
                                      child: Card(
                                        surfaceTintColor: Colors.white,
                                        color: Colors.white,
                                        child: Column(
                                          children: [
                                            Stack(
                                              children: [
                                                ClipRRect(
                                                    borderRadius: BorderRadius.circular(15),
                                                    child: SizedBox(
                                                        height: 150,
                                                        width: double.maxFinite,
                                                        child: Image.file(File(course.thumbnailPath!.replaceAll('%20', ' ')), fit: BoxFit.cover))
                                                ),
                                                Positioned(
                                                  left: 10,
                                                  top: 10,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: appColorYellow,
                                                        borderRadius: BorderRadius.circular(100)
                                                    ),
                                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    child: Text(course.className ?? '', style: setTextStyle(10, FontWeight.w500)),
                                                  ),
                                                ),
                                                Positioned(
                                                  left: 10,
                                                  bottom: 10,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: getColorFromHexString(course.courseCategory?.colorCode),
                                                        borderRadius: BorderRadius.circular(100)
                                                    ),
                                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    child: Row(
                                                      children: [
                                                        Image.file(File((course.courseCategory?.iconPath ?? '').replaceAll('%20', ' ')), fit: BoxFit.cover, height: 20),
                                                        const SizedBox(width: 4),
                                                        Text(course.courseCategory?.categoryName ?? '', style: setTextStyle(10, FontWeight.w500)),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 10),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                          flex: 4,
                                                          child: Text(course.courseName ?? '', style: setTextStyle(14, FontWeight.w500), softWrap: true)
                                                      ),
                                                      const SizedBox(width: 4),
                                                      Flexible(
                                                        flex: 3,
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              color: getColorFromHexString(course.subjectColorCode),
                                                              borderRadius: BorderRadius.circular(100)
                                                          ),
                                                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                          child: Text(course.subjectName ?? '', style: setTextStyle(10, FontWeight.w500)),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      (course.durationUnit != null && course.durationValue != null)?
                                                      Row(
                                                        children: [
                                                          Image.asset('assets/icons/clock.png', scale: 2.5, color: Colors.black),
                                                          const SizedBox(width: 4),
                                                          Text('${course.durationValue ?? ''} ${course.durationUnit ?? ''}', style: setTextStyle(12, FontWeight.w500))
                                                        ],
                                                      ):
                                                      const SizedBox(),
                                                      InkWell(
                                                          onTap: (){
                                                            deleteCourseData(context, course);
                                                          },
                                                          child: Container(
                                                              decoration: BoxDecoration(
                                                                  color: Colors.red[400],
                                                                  shape: BoxShape.circle
                                                              ),
                                                              padding: const EdgeInsets.all(4),
                                                              child: const Icon(Icons.delete, color: Colors.white, size: 20))
                                                      ),
                                                      // getCircularPercentIndicatorWidget(0.25, '25 %')
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )).toList()
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ):
                    const SizedBox.shrink();
                  }
                ),
                Consumer<DownloadedDocumentsProvider>(
                  builder: (context, value, child){
                    downloadedDocuments = value.downloadedDocuments;
                    return downloadedDocuments.isNotEmpty?
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Document', style: setTextStyle(20, FontWeight.w600)),
                            // Text('View all', style: setTextStyle(12, FontWeight.w500)),
                          ],
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                            spacing: 10,
                            children: downloadedDocuments.map((currentDocument) {
                              return SizedBox(
                                width: MediaQuery.of(context).size.width*0.48,
                                height: 240,
                                child: GestureDetector(
                                  onTap: (){
                                    nextScreen(context, ViewContent(content: currentDocument, downloaded: true));
                                  },
                                  child: Card(
                                    surfaceTintColor: Colors.white,
                                    color: Colors.white,
                                    elevation: 4,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          child: Stack(
                                            fit: StackFit.expand,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(5.0),
                                                child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(8),
                                                    child: currentDocument.thumbnail != null ?
                                                    Image.file(File(currentDocument.thumbnail?.fileName ?? ''), fit: BoxFit.cover):
                                                    Image.asset('assets/images/media1.png',fit: BoxFit.cover)
                                                ),
                                              ),
                                              Positioned(
                                                  top: 10,
                                                  left: 10,
                                                  child: Wrap(
                                                    children: currentDocument.classId.map((grade) => Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(40), color: appColorYellow),
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                        child: Text(
                                                          grade.name ?? '',
                                                          style: setTextStyle(10, FontWeight.w500),
                                                        ),
                                                      ),
                                                    ),
                                                    ).toList(),
                                                  )

                                              ),
                                              Positioned(
                                                  bottom: 10,
                                                  left: 10,
                                                  child: Wrap(
                                                    children: currentDocument.subjectId.map((subject) =>
                                                        Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(40), color: appColorSkyBlue),
                                                          child: Padding(
                                                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                            child: Text(
                                                              subject.name ?? '',
                                                              style: setTextStyle(10, FontWeight.w500),
                                                            ),
                                                          ),
                                                        ),
                                                    ).toList(),
                                                  )

                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      currentDocument.title ?? 'TITLE',
                                                      maxLines: 2,
                                                      overflow:
                                                      TextOverflow.ellipsis,
                                                      style: setTextStyle(10, FontWeight.w600),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if(currentDocument.visibility != 'Public')
                                                const SizedBox(height: 5),
                                              Flexible(
                                                child: Text(
                                                  currentDocument.description ?? 'DESCRIPTION',
                                                  maxLines: 3,
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                  style: setTextStyle(7, FontWeight.w400,appColorBlack.withOpacity(.50)),
                                                ),
                                              ),
                                              const SizedBox(height: 5),
                                              Align(
                                                alignment: AlignmentDirectional.centerEnd,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(bottom: 5),
                                                  child: InkWell(
                                                      onTap: (){
                                                        deleteDocumentData(context, currentDocument);
                                                      },
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                              color: Colors.red[400],
                                                              shape: BoxShape.circle
                                                          ),
                                                          padding: const EdgeInsets.all(4),
                                                          child: const Icon(Icons.delete, color: Colors.white, size: 20))
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        vGap(15),
                      ],
                    ):
                    const SizedBox.shrink();
                  },
                ),
                Consumer<DownloadedEbookProvider>(
                  builder: (context, value, child){
                    downloadedEbooks = value.downloadedEbooks;
                    return downloadedEbooks.isNotEmpty?
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Ebooks', style: setTextStyle(20, FontWeight.w600)),
                            // Text('View all', style: setTextStyle(12, FontWeight.w500)),
                          ],
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                            spacing: 10,
                            children: downloadedEbooks.map((currentEbook) {
                              return SizedBox(
                                width: MediaQuery.of(context).size.width*0.48,
                                height: 210,
                                child: GestureDetector(
                                  onTap: (){
                                    nextScreen(context,EbookDetails(ebook: currentEbook, isDownloaded: true));
                                  },
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: SizedBox(
                                            width: 165,
                                            height: 170,
                                            child: Image.file(File(currentEbook.coverImage), fit: BoxFit.cover)
                                        ),
                                      ),
                                      Flexible(
                                          child: Text(
                                              currentEbook.title,
                                              style:
                                              setTextStyle(12, FontWeight.w500,)
                                          )
                                      ),
                                      Row(
                                        children: currentEbook.author.map((e) => Text(e,style: setTextStyle(10, FontWeight.w600,appColorYellow))).toList(),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        vGap(15),
                      ],
                    ):
                    const SizedBox.shrink();
                  },
                ),
                Consumer<DownloadedFlashcardProvider>(
                    builder: (context, value, child) {
                      downloadedFlashcards = value.downloadedFlashcards;
                      return downloadedFlashcards.isNotEmpty?
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Flashcards', style: setTextStyle(20, FontWeight.w600)),
                              // Text('View all', style: setTextStyle(12, FontWeight.w500)),
                            ],
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Wrap(
                              spacing: 10,
                              children: downloadedFlashcards.map((currentFlashcard) {
                                return SizedBox(
                                  width: MediaQuery.of(context).size.width*0.48,
                                  height: 210,
                                  child: GestureDetector(
                                    onTap: (){

                                    },
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: SizedBox(
                                              width: 165,
                                              height: 170,
                                              child: Image.file(File(currentFlashcard.thumbnail), fit: BoxFit.cover)
                                          ),
                                        ),
                                        Flexible(
                                            child: Text(
                                                currentFlashcard.title,
                                                style:
                                                setTextStyle(14, FontWeight.w500,)
                                            )
                                        ),
                                        Flexible(
                                            child: Text(
                                                currentFlashcard.description,
                                                style:
                                                setTextStyle(11, FontWeight.w500,)
                                            )
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          vGap(15),
                        ],
                      ):
                      const SizedBox.shrink();
                    }
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Media', style: setTextStyle(20, FontWeight.w600)),
                    Text('View all', style: setTextStyle(12, FontWeight.w500)),
                  ],
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Wrap(
                    spacing: 10,
                    children: [
                      for(int i=0; i<2; i++)
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.45,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                  height: 100,
                                  width: double.maxFinite,
                                  child: Image.asset('assets/images/course.png', fit: BoxFit.cover,)),
                              Text('What are things made of', style: setTextStyle(14, FontWeight.w500))
                            ],
                          ),
                        )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
