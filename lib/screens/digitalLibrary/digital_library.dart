import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/digitalLibraryModels/folder_list_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/bottomNavigationBar/media_screen.dart';
import 'package:caprics/screens/digitalLibrary/documents.dart';
import 'package:caprics/screens/digitalLibrary/digital_library_folder_content.dart';
import 'package:caprics/screens/digitalLibrary/ebook/ebook_screen.dart';
import 'package:caprics/screens/digitalLibrary/flashcards/flashcard_categories.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/services/digitalLibrary/documents_service_library.dart';
import 'package:caprics/services/digitalLibrary/get_digital_library_folders.dart';
import 'package:caprics/services/media/dashboardContent/media_dashboard_content.dart';
import 'package:caprics/services/nurtureLab/get_grades.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DigitalLibrary extends StatefulWidget {
  const DigitalLibrary({super.key});

  @override
  State<DigitalLibrary> createState() => _DigitalLibraryState();
}

class _DigitalLibraryState extends State<DigitalLibrary> {

  List digitalLibList = [
    {
      'title': "Document",
      'image': "assets/icons/pdf_icon.png"
    },
    {
      'title': "Media",
      'image': "assets/icons/media_icon.png"
    },
    {
      'title': "E-Book",
      'image': "assets/icons/pdf_icon.png"
    },
    {
      'title': "Flashcard",
      'image': "assets/icons/media_icon.png"
    },
  ];

  List<String>? selectedGrade,selectedSubject;
  List<String> uniqueGradeIds = [], uniqueSubjectIds = [];
  late List<GradeModel> grades;
  List<List<String>> gradeList = [], subjectList = [];
  bool gradesFetched =false, subjectsFetched = false;
  int documentContentLength = 0, mediaContentLength =0;

  late Future<FolderListModels> folderListFuture;

  @override
  void initState() {
    super.initState();
    folderListFuture = getFolderList();

    getGrades().then((value) {
      grades = value;
      getMediaDashboardContent(value).then((dashboardContent) {
        mediaContentLength = dashboardContent[1].total;
        if(mounted) {
          setState(() {});
        }
      });
      gradesFetched = true;
      for(var grade in grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          uniqueGradeIds.add(grade.gradeId);
        }

        for(var subject in grade.sections) {
          if(subject.subject != null) {
            if(!uniqueSubjectIds.contains(subject.subject?.subjectId)){
              subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
              uniqueSubjectIds.add(subject.subject!.subjectId);
            }
          }
        }
      }
      if(mounted) {
        setState(() {}
        );
      }
      // debugPrint('in grade@@: ${uniqueGradeIds.length} // $value');
    });
    getDocuments().then((value) {
      documentContentLength = value[1].total;
      if(mounted) {
        setState(() {});
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Digi Lab', back: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: Constants.prod? 2 : digitalLibList.length,
                    // The length Of the array
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      childAspectRatio: 11/8,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final libItem = digitalLibList[index];
                      return Padding(
                        padding: const EdgeInsets.only(left: 5, right: 5, top: 5, bottom: 5),
                        child: InkWell(
                          onTap: (){
                            switch(index){
                              case 0:
                                nextScreen(context, const Document());
                                break;
                              case 1:
                                Constants.prod ?
                                nextScreen(
                                    context,
                                    const Scaffold(
                                      backgroundColor: Colors.white,
                                      body: SafeArea(
                                          child:
                                          Center(child: MediaScreen())),
                                    )) :
                                nextScreen(context, const LandingScreen(landingIndex: 2));
                                break;
                              case 2:
                                nextScreen(context, const EbookScreens());
                                break;
                              case 3:
                                nextScreen(context, const FlashcardCategoriesScreen());
                                break;
                            }
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: appColorYellow.withOpacity(.10)
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8,right: 8,top: 10,bottom: 10),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(libItem['image'],height: 30,),
                                    Text(libItem['title'], style: setTextStyle(14, FontWeight.w600),textAlign: TextAlign.center,),
                                    Text(index==0? '$documentContentLength document': index == 1? '$mediaContentLength media': index == 2? 'ebook': 'flashcard', style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                                  ],
                                ),
                              )
                          ),
                        ),
                      );
                    },
                ),
                if(!Constants.prod)
                  FutureBuilder<FolderListModels>(
                      future: folderListFuture,
                      builder: (context,snapshot){
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(color: appColorYellow,),),
                          );
                        }
                        else if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              "Something Went Wrong ${snapshot.error.toString()}",
                              style: setTextStyle(15, FontWeight.w600),
                            ),
                          );
                        }
                        else if (!snapshot.hasData) {
                          return Container(
                            width: 100,
                            height: 100,
                            color: Colors.red,
                          ); // Replace with an appropriate loading state
                        }
                        else if(snapshot.hasData){
                          final folderListDetails = snapshot.data;
                          return Column(
                            children: [
                              if(folderListDetails!.data!.isNotEmpty)
                                Padding(
                                  padding:const EdgeInsets.symmetric(vertical: 10),
                                  child: GridView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: folderListDetails.data!.length,
                                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 15,
                                        childAspectRatio: 11/8,
                                        mainAxisSpacing: 10,
                                      ),
                                      itemBuilder: (context, index) {
                                        final folderListItem = folderListDetails.data![index];
                                        return Padding(
                                          padding: const EdgeInsets.only(left: 5, right: 5, top: 5, bottom: 5),
                                          child: InkWell(
                                            onTap: (){
                                              nextScreen(context, DigitalLibraryFolderContent(
                                                id: folderListItem.sId.toString(),
                                                title: folderListItem.name ?? 'Digital Library',
                                              ));
                                            },
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10),
                                                    color: appColorYellow.withOpacity(.10)
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 8,right: 8,top: 10,bottom: 10),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      SvgPicture.network(
                                                        (folderListItem.icon ?? '').contains('s3')?
                                                        (folderListItem.icon ?? ''):
                                                        Constants.capricsUploadsAPI + (folderListItem.icon ?? ''),
                                                        height: 30,
                                                        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                                                      ),
                                                      Text('${folderListItem.name}', style: setTextStyle(14, FontWeight.w600),textAlign: TextAlign.center,),
                                                      Text('${folderListItem.noOfPlanners} document', style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                                                    ],
                                                  ),
                                                )
                                            ),
                                          ),
                                        );
                                      }),
                                ),

                              if (folderListDetails.data!.isEmpty)
                                SizedBox(
                                  height: 100,
                                  child: Center(
                                      child: Text('Folder List is Empty',
                                        style: setTextStyle(15, FontWeight.w600),
                                      )),
                                ),
                            ],
                          );
                        }
                        else{
                          return Container();
                        }
                      }),
              ],
            ),
          ),
        ),
      ),

    );
  }
}
