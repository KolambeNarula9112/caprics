import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
// import 'package:caprics/models/digitalLibraryModels/content_category.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/screens/digitalLibrary/view_content.dart';
import 'package:caprics/services/digitalLibraryService/documents_service_library.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class Document extends StatefulWidget {
  const Document({super.key});

  @override
  State<Document> createState() => _DocumentState();
}

class _DocumentState extends State<Document> {
  late List<GradeModel> grades;
  late List<MasterSubjectModel> subjects;
  bool gradesFetched =false, subjectsFetched = false;
  TextEditingController searchController = TextEditingController();

  List<String> uniqueContentCategoryIds =[];
  List<bool> contentCategorySelected = [];
  List<ContentCategory> uniqueContentCategory = [];
  List<List<String>> gradeList = [];
  List<DashboardContentModel> apiResponse = [];
  List<DashboardContentModel> filteredContent = [];
  bool loading = false, atLeastOneSelected = false, isVisible = false;
  FocusNode searchFocusNode = FocusNode();
  double animationsHeight = 0;
  List<String>? selectedGrade;
  List<String> uniqueGradeIds = [];


  @override
  void initState() {
    super.initState();

    getDocuments().then((value) {
      if(value != 'failed') {
        apiResponse = value;
        filteredContent = value;
        for(DashboardContentModel item in value) {
          if(item.contentCategory != null) {
            if(!uniqueContentCategoryIds.contains(item.contentCategory?.id)) {
              uniqueContentCategoryIds.add(item.contentCategory!.id!);
              contentCategorySelected.add(false);
              uniqueContentCategory.add(item.contentCategory!);
            }
          }
          setState(() {loading = true;});
        }
        // filterCont(init: true);
      }
    });


    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      for(var grade in grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          uniqueGradeIds.add(grade.gradeId);
        }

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

  filterCont({search = ''}) {
    if(search == '') {
      searchController.clear();
    }
    bool contentId = false, classId = false;
    filteredContent = apiResponse.where((contentItem) {
      if(!atLeastOneSelected) {
        return (((selectedGrade?[1] == contentItem.classId?.id) || selectedGrade?[1] ==null) &&
            (contentItem.title ?? '').toLowerCase().contains(search.toLowerCase()));
      } else {
        contentId = false; classId = false;
        if(contentItem.contentCategory != null){
          for(int j=0; j<contentCategorySelected.length; j++) {
            if(contentCategorySelected[j] && contentItem.contentCategory?.id == uniqueContentCategory[j].id) {
              contentId = true;
            }
          }
          classId  = ((selectedGrade?[1] == contentItem.classId?.id) || selectedGrade?[1] ==null) ;
        }
        return (contentId && classId &&
            (contentItem.title ?? '').toLowerCase().contains(search.toLowerCase()));
      }
    }).toList();
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Documents', back: true, search: true, searchFunction: searchFunction),
      body: SafeArea(
        child: loading ?
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: animationsHeight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: TextFormField(
                          onChanged: (searchInput) {
                            filterCont(search: searchInput);
                          },
                          controller: searchController,
                          decoration: searchTextInputDecoration.copyWith(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            hintText: 'Search...',
                            hintStyle: setTextStyle(12.0, FontWeight.w700, Colors.grey),

                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: animationsHeight == 0? Colors.transparent: appColorYellow, width: 1),
                                borderRadius: BorderRadius.circular(10)
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedGrade,
                  buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        border: Border.all(color: appColorYellow, width: 1),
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
                    selectedGrade = changedGrade as List<String>;
                    // setState(() {
                    //   print('idd@@${ selectedGrade?[1]}');
                    //
                    // });
                    filterCont();
                  },
                ),
                if(uniqueContentCategory.isNotEmpty)
                  SizedBox(
                    height: 70,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: uniqueContentCategory.length,
                      itemExtent: 70,
                      itemBuilder: (context, index) {
                        final playListItem = uniqueContentCategory[index];
                        return Padding(
                          padding: const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 0),
                          child: GestureDetector(
                              onTap: (){
                                contentCategorySelected[index] = !contentCategorySelected[index];
                                atLeastOneSelected = false;
                                for(var item in contentCategorySelected) {
                                  if(item) {
                                    atLeastOneSelected = true;
                                    break;
                                  }
                                }
                                // setState(() {});
                                filterCont();
                              },
                              child: CustomPaint(
                                painter: CategorySelectorPainter(color: contentCategorySelected[index]? getColorFromHexString('${playListItem.colorCode}'): Colors.transparent),
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: Center(
                                      child: Text(
                                          playListItem.name ?? '',
                                          style: setTextStyle(11, FontWeight.w400, contentCategorySelected[index]? Colors.white: Colors.black),
                                          textAlign: TextAlign.center
                                      )
                                  ),
                                ),
                              )
                            // Container(
                            //   alignment: Alignment.center,
                            //   decoration: BoxDecoration(
                            //     // color: contentCategorySelected[index]? getColorFromHexString('${playListItem.colorCode}'): Colors.red,
                            //     image: DecorationImage(
                            //         image: Svg(
                            //             'assets/icons/doc_elipse.svg',
                            //             color: contentCategorySelected[index]? getColorFromHexString('${playListItem.colorCode}'): Colors.red
                            //         ),
                            //       colorFilter: ColorFilter.mode(
                            //           contentCategorySelected[index]? getColorFromHexString('${playListItem.colorCode}'): Colors.red,
                            //           BlendMode.color
                            //       )
                            //     ),
                            //   ),
                            //   child: Padding(
                            //     padding: const EdgeInsets.all(8.0),
                            //     child: Text(
                            //       '${playListItem.name}',
                            //       style: setTextStyle(8, FontWeight.w700, contentCategorySelected[index]? Colors.white: Colors.black),
                            //       textAlign: TextAlign.center,
                            //     ),
                            //   ),
                            // ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 10,),
                (subjectsFetched && gradesFetched) ?
                (filteredContent.isNotEmpty?
                GridView.builder(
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
                      final currentContent = filteredContent[index];
                      return GestureDetector(
                        onTap: (){
                          debugPrint('current: $currentContent');
                          debugPrint('current: ${currentContent.document?.fileName}');
                          debugPrint('current doc type: ${currentContent.documentType}');
                          currentContent.document != null?
                          nextScreen(context, ViewContent(content: currentContent,)
                          ): null;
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
                                          child: currentContent.thumbnail != null ?
                                          Image.network(Constants.capricsUploadsAPI + currentContent.thumbnail!.fileName!, fit: BoxFit.cover) :
                                          Image.asset('assets/images/media1.png',fit: BoxFit.cover)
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
                                            getGradeName(currentContent.classId?.id),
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
                                            getSubjectName(currentContent.subjectId?.id),
                                            style: setTextStyle(10, FontWeight.w500),
                                          ),
                                        ),
                                      ),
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
                                            currentContent.title ?? 'TITLE',
                                            maxLines: 2,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: setTextStyle(10, FontWeight.w600),
                                          ),
                                        ),
                                        currentContent.visibility == 'Public' ?
                                        IconButton(
                                            onPressed: (){
                                              FileDownloader.downloadFile(
                                                  url: '${Constants.capricsUploadsAPI}${currentContent.document?.fileName}' ,
                                                  name: "${currentContent.document?.originalName}",
                                                  notificationType: NotificationType.all,
                                                  onProgress: (String? fileName, double progress) {
                                                    debugPrint('FILE fileName HAS PROGRESS $progress');
                                                  },
                                                  onDownloadCompleted: (String path) {
                                                    debugPrint('FILE DOWNLOADED TO PATH: $path');
                                                  },
                                                  onDownloadError: (String error) {
                                                    debugPrint('DOWNLOAD ERROR: $error');
                                                  });
                                            },
                                            padding: const EdgeInsets.all(4),
                                            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                            icon: Image.asset('assets/icons/download.png',height: 20,)
                                        ):
                                        const SizedBox()
                                      ],
                                    ),
                                    if(currentContent.visibility != 'Public')
                                      const SizedBox(height: 5),
                                    Flexible(
                                      child: Text(
                                        currentContent.description ?? 'DESCRIPTION',
                                        maxLines: 3,
                                        overflow:
                                        TextOverflow.ellipsis,
                                        style: setTextStyle(7, FontWeight.w400,appColorBlack.withOpacity(.50)),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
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
                    }):
                Center(child: Text('No Content Found!', style: setTextStyle(15, FontWeight.w500),),)
                ) :
                const SizedBox.shrink()
              ],
            ),
          ),
        ) :
        Center(
          child: CircularProgressIndicator(color: appColorYellow),
        )
      ),
    );
  }



  searchFunction() async {
    animationsHeight = (animationsHeight == 65? 0: 65) ;
    setState(() {});
    searchController.clear();
    FocusScope.of(context).unfocus();
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
