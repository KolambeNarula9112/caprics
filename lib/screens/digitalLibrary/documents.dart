import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/digitalLibraryModels/content_category.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/screens/digitalLibrary/pdf_screen.dart';
import 'package:caprics/services/digitalLibraryService/documents_service_library.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class Document extends StatefulWidget {
  const Document({super.key});

  @override
  State<Document> createState() => _DocumentState();
}

class _DocumentState extends State<Document> {
  // final List<String> selectedClass = ['class1', 'class2',];
  // String? classSelected;

  // List gradeList = [
  //   {
  //     'titleImage': 'assets/images/media1.png',
  //     'title': 'What Are Things ',
  //     'dec': "Lorem Ipsum is simply dummy text Lorem Ipsum is simply dummy text of the simply",
  //   },
  //   {
  //     'titleImage': 'assets/images/media2.png',
  //     'title': 'What Are Things ',
  //     'dec': "Lorem Ipsum is simply dummy text Lorem Ipsum is simply dummy text of the simply",
  //   },
  //   {
  //     'titleImage': 'assets/images/media1.png',
  //     'title': 'What Are Things ',
  //     'dec': "Lorem Ipsum is simply dummy text Lorem Ipsum is simply dummy text of the simply",
  //   },
  // ];

  List playList = [
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
  ];

  late List<GradeModel> grades;
  late List<MasterSubjectModel> subjects;
  bool gradesFetched =false, subjectsFetched = false;

  List<String> uniqueContentCategoryIds =[];
  List<ContentCategory> uniqueContentCategory=[];
  List<List<String>> gradeList = [];
  dynamic apiResponse;
  dynamic filteredContent;
  bool loading = false;


  List<String>? selectedGrade;
  List<String> uniqueGradeIds = [];


  @override
  void initState() {
    super.initState();

    // getGrades().then((value) {
    //   grades = value;
    //   gradesFetched = true;
    //
    //   for(var grade in grades) {
    //     if(!uniqueGradeIds.contains(grade.gradeId)) {
    //       gradeList.add([grade.gradeName, grade.gradeId]);
    //       uniqueGradeIds.add(grade.gradeId);
    //     }
    //
    //     // for(var subject in grade.sections) {
    //     //   if(subject.subject != null) {
    //     //     if(!uniqueSubjectIds.contains(subject.subject?.subjectId)){
    //     //       subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
    //     //       uniqueSubjectIds.add(subject.subject!.subjectId);
    //     //     }
    //     //   }
    //     // }
    //   }
    //   setState(() {});
    // });


    getDocuments().then((value) {
      apiResponse = value;
      for(var item in value) {
        if(item.containsKey('contentCategory') && item['contentCategory'] != null) {
          if(!uniqueContentCategoryIds.contains(item['contentCategory']['_id'])) {
            uniqueContentCategoryIds.add(item['contentCategory']['_id']);
            uniqueContentCategory.add(ContentCategory.fromJson(item['contentCategory']));
          }
        }

        setState(() {
          loading = true;

        });
      }
      filterCont(init: true);
    });


    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      for(var grade in grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          uniqueGradeIds.add(grade.gradeId);
        }

        // for(var subject in grade.sections) {
        //   if(subject.subject != null) {
        //     if(!uniqueSubjectIds.contains(subject.subject?.subjectId)){
        //       subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
        //       uniqueSubjectIds.add(subject.subject!.subjectId);
        //     }
        //   }
        // }
      }
      if(mounted) {
        setState(() {}
        );
      }
      debugPrint('in grade@@: ${uniqueGradeIds.length} // $value');
    });

    getMasterSubjects().then((value) {
      subjects = value;
      subjectsFetched = true;
      if(mounted) {
        setState(() {});
      }
      debugPrint('in subject: $subjects');
    });

  }

  List<String>? onTapId;
  getGradeName(gradeID) {
    for(var grade in grades) {
      if(grade.gradeId.toString() == gradeID) {
        return grade.gradeName;
      }
    }
    return 'Grade-Name';
  }

  getSubjectName(subjectId) {
    for(var subject in subjects) {
      if(subject.id == subjectId){
        return subject.name;
      }
    }
    return 'Subject-Name';
  }

  filterCont({init = false}) {
    bool contentId = false, classId = false;
    filteredContent = apiResponse.where((contentItem) {

      if(contentItem['contentCategory'] != null){
        debugPrint('## $uniqueContentCategoryIds');
        debugPrint('list@ ${contentItem['contentCategory']['_id']} //${selectedGrade?[1]}  ''  ${contentItem['classId']['_id']}');
        if(init) {
          if(uniqueContentCategoryIds.contains(contentItem['contentCategory']['_id'])) {
            contentId = true;
          }
        } else {

        }
        // for(var id in uniqueContentCategoryIds) {
        //
        // }
        // contentId = (course['contentCategory']['_id'] == onTapId );
        classId  = ((selectedGrade?[1] == contentItem['classId']['_id']) || selectedGrade?[1] ==null) ;
      }

     // bool classId = selectedClass == course['classId']['_id'];

      return (contentId && classId);

    }).toList();
    debugPrint('apiresponse ${apiResponse.length}');
    setState(() {
     // loading = true;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getBackButtonAppBar(context, 'Documents', back: true, search: true, searchFunction: searchFunction),
      body: SafeArea(
        child: loading
            ? SingleChildScrollView(
               child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                  child: Column(
                    children: [
                      DropdownButton2(
                        isExpanded: true,
                        underline: Container(),
                        value: selectedGrade,
                        buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: appColorYellow,
                                  width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                        ),
                        iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down_rounded)),
                        dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            scrollbarTheme: ScrollbarThemeData(
                                thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                            )
                        ),
                        menuItemStyleData: const MenuItemStyleData(
                            height: 40
                        ),
                        hint: Text(
                          '-- select --',
                          style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                        ),
                        items: gradeList.map((grade) {
                          return DropdownMenuItem(
                              value: grade,
                              child: Text(
                                grade[0],
                                style: setTextStyle(14.0, FontWeight.w400),
                              ));
                        }).toList(),
                        onChanged: (changedGrade) {
                          setState(() {
                            selectedGrade = changedGrade as List<String>;
                            print('idd@@${ selectedGrade?[1]}');

                          });
                          filterCont();
                        },
                      ),
                      // DropdownButton2(
                      //   isExpanded: true,
                      //   underline: Container(),
                      //   value: selectedGrade,
                      //   buttonStyleData: ButtonStyleData(
                      //       decoration: BoxDecoration(
                      //         border: Border.all(color: appColorYellow, width: 1),
                      //         borderRadius: BorderRadius.circular(10),
                      //       ),
                      //       padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                      //   ),
                      //   iconStyleData: const IconStyleData(icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      //   dropdownStyleData: DropdownStyleData(
                      //       maxHeight: 200,
                      //       scrollbarTheme: ScrollbarThemeData(thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                      //       )
                      //   ),
                      //   menuItemStyleData: const MenuItemStyleData(height: 40),
                      //   hint: Text('-- select --', style: setTextStyle(12.0, FontWeight.w700, Colors.grey),),
                      //   items: gradeList.map((subject) {
                      //     return DropdownMenuItem(
                      //         value: subject,
                      //         child: Text(subject[0],
                      //           style: setTextStyle(14.0, FontWeight.w400),
                      //         ));
                      //   }).toList(),
                      //   onChanged: (changedSubject) {
                      //     selectedGrade = changedSubject as List<String>;
                      //     // setState(() {
                      //     //
                      //     //  // filterContent();
                      //     //   //classSelected = changedSubject;
                      //     // });
                      //   },
                      // ),
                      SizedBox(
                        height: 60,
                        child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: uniqueContentCategory.length,
                                itemExtent: /*MediaQuery.of(context).size.width-*/
                                65,
                                itemBuilder: (context, index) {
                                  final playListItem = uniqueContentCategory[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 0),
                                    child: GestureDetector(
                                      onTap: (){
                                        onTapId?.add("${playListItem.id}");
                                        filterCont();
                                        // if( playListItem.id == apiResponse['contentCategory']['_id']){
                                        //   print('@@@');
                                        // }

                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: Svg('assets/icons/doc_elipse.svg',color: getColorFromHexString('${playListItem.colorCode}') )
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text('${playListItem.name}',
                                            style: setTextStyle(8, FontWeight.w700,Colors.white),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                  // if(playListItem != null){
                                  //
                                  // }
                                  // else{
                                  //   return SizedBox(
                                  //     child: Center(
                                  //         child: Text('PlayList Data is Empty',
                                  //           style: setTextStyle(15, FontWeight.w600),
                                  //         )),
                                  //   );
                                  // }

                                }
                                ),
                      ),
                      const SizedBox(height: 10,),
                      (subjectsFetched && gradesFetched)
                          ? GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 5,
                                  childAspectRatio: 0.8),
                              itemCount: filteredContent.length,
                              itemBuilder: (context, index) {
                                final gradeItem = filteredContent[index];
                                return GestureDetector(
                                  onTap: (){
                                    bool isPDF = gradeItem['documentType'] == 'Pdf';
                                    gradeItem['thumbnail'] != null
                                    ? nextScreen(
                                        context,
                                         PdfScreen(
                                             file: Constants.capricsUploadsAPI + (isPDF ? gradeItem['document']['fileName'] : gradeItem['thumbnail']['fileName']),
                                             isPDF: isPDF
                                         )
                                    )
                                        : null;
                                   },
                                  child: Card(
                                    surfaceTintColor: Colors.white,
                                    color: Colors.white,
                                    elevation: 4,
                                    child: Column(
                                      children: [
                                        Flexible(
                                          child: Stack(
                                            fit: StackFit.expand,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(5.0),
                                                child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(8),
                                                    child: gradeItem['thumbnail'] != null
                                                        ? Image.network(Constants.capricsUploadsAPI + gradeItem['thumbnail']['fileName'], fit: BoxFit.cover,)
                                                        : Image.asset('assets/images/media1.png',fit: BoxFit.cover,)

                                                   //  (gradeItem['documentType'] == 'Pdf')
                                                   // ?  Image.network(
                                                   //    Constants.capricsUploadsAPI + gradeItem['document']['fileName'],
                                                   //    fit: BoxFit.cover,
                                                   //    // height: 15,
                                                   //  )
                                                   //  : Image.network(
                                                   //    Constants.capricsUploadsAPI + gradeItem['thumbnail']['fileName'],
                                                   //    fit: BoxFit.cover,
                                                   //   // height: 15,
                                                   //  ),
                                                   // Image.asset(gradeItem['titleImage'],fit: BoxFit.cover,)
                                                  // Image.asset('assets/images/media1.png',fit: BoxFit.cover,)
                                                ),
                                              ),
                                              Positioned(
                                                top: 10,
                                                left: 10,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(40), color: appColorYellow),
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    child: Text(
                                                      getGradeName(gradeItem['classId']),
                                                      style: setTextStyle(10, FontWeight.w500),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                bottom: 10,
                                                left: 10,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(40), color: appColorSkyBlue),
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    child: Text(
                                                      getSubjectName(gradeItem['subjectId']),
                                                      style: setTextStyle(10, FontWeight.w500),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      gradeItem['title'],
                                                      maxLines: 2,
                                                      overflow:
                                                      TextOverflow.ellipsis,
                                                      style: setTextStyle(10, FontWeight.w600),
                                                    ),
                                                  ),
                                                  gradeItem['visibility'] == 'Public'
                                                      ? Image.asset('assets/icons/download_video.png',height: 20,)
                                                      : const SizedBox()
                                                ],
                                              ),
                                              const SizedBox(height: 5),
                                              Flexible(
                                                child: Text(
                                                  gradeItem['description'],
                                                  maxLines: 3,
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                  style: setTextStyle(7, FontWeight.w400,appColorBlack.withOpacity(.50)),
                                                ),
                                              ),
                                              // if(widget.currentCategory.isAssignedToStudents && (isAssignAccess ?? false))
                                              //   Padding(
                                              //     padding: const EdgeInsets.only(top: 10, bottom: 5),
                                              //     child: Row(
                                              //       mainAxisAlignment: MainAxisAlignment.end,
                                              //       children: [
                                              //         InkWell(
                                              //           onTap: () {
                                              //             showAssignToClassBottomSheet(context, filteredCourses[index].gradeId.id, filteredCourses[index].id, filteredCourses[index].name);
                                              //           },
                                              //           child: Container(
                                              //             decoration: BoxDecoration(
                                              //                 borderRadius: BorderRadius.circular(20),
                                              //                 color: Colors.black
                                              //             ),
                                              //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              //             child: Text(
                                              //               'Assign',
                                              //               style: setTextStyle(15, FontWeight.w500, Colors.white),
                                              //             ),
                                              //           ),
                                              //         ),
                                              //       ],
                                              //     ),
                                              //   ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                          })
                          :  const SizedBox.shrink()
                    ],
                  ),
                ))
            : Center(
                  child: CircularProgressIndicator(color: appColorYellow,),
        )
      ),
    );
  }



  searchFunction(){

  }
}
