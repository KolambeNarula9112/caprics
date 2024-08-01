import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/offlineSync/document/download_document_data.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/models/subjectModels/school_admin_subject_model.dart';
import 'package:caprics/screens/digitalLibrary/view_content.dart';
import 'package:caprics/services/digitalLibrary/documents_service_library.dart';
import 'package:caprics/services/nurtureLab/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Document extends StatefulWidget {
  const Document({super.key});

  @override
  State<Document> createState() => _DocumentState();
}

class _DocumentState extends State<Document> {
  late List<GradeModel> grades;
  late List<SchoolAdminSubjectModel> subjects;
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
  String lastSearch = '', currentDownloadingContent = '';
  double animationsHeight = 0;
  List<String>? selectedGrade;
  List<String> uniqueGradeIds = [];
  DashboardContentPaginationDataModel? dashboardContentPaginationData;
  int page = 1;


  @override
  void initState() {
    super.initState();
    initializeValues();
  }

  initializeValues() async{
    await getGrades().then((value) async {
      grades = value;
      gradesFetched = true;
      for(var grade in grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          selectedGrade = gradeList[0];
          uniqueGradeIds.add(grade.gradeId);
        }
      }
      // await initializeData();
      if(mounted) {
        setState(() {});
      }
    });
    await getSchoolAdminSubjectsByBranchId().then((value) {
      subjects = value;
      subjectsFetched = true;
      if(mounted) {
        setState(() {});
      }
    });
    await initializeData();
    filterCont();
  }

  initializeData() async {
    await getDocuments(gradeId: selectedGrade![1], page: page).then((value) {
      if(value != 'failed') {
        page++;
        dashboardContentPaginationData = value[1];
        apiResponse = [...apiResponse, ...value[0]];
        apiResponse.removeWhere((element) => ((element.contentUrl ?? '').isEmpty && element.document == null));
        filteredContent = [...filteredContent, ...value[0]];
        filteredContent.removeWhere((element) => ((element.contentUrl ?? '').isEmpty && element.document == null));
        for(DashboardContentModel item in value[0]) {
          if(item.contentCategory != null) {
            if(!uniqueContentCategoryIds.contains(item.contentCategory?.id)) {
              uniqueContentCategoryIds.add(item.contentCategory!.id!);
              contentCategorySelected.add(false);
              uniqueContentCategory.add(item.contentCategory!);
            }
          }
        }
        setState(() {loading = true;});
      }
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

  filterCont({search = ''}) async {
    if(search == '') {
      searchController.clear();
    }
    bool contentId = false, classId = false;
    filteredContent = apiResponse.where((contentItem) {
      if(!atLeastOneSelected) {
        bool found = false;
        for(var grade in contentItem.classId) {
          if(selectedGrade?[1] == grade.id) {
            found = true;
            break;
          }
        }
        return ((found || selectedGrade?[1] ==null) &&
            (contentItem.title ?? '').toLowerCase().contains(search.toLowerCase()));
      } else {
        contentId = false; classId = false; bool found = false;
        if(contentItem.contentCategory != null){
          for(int j=0; j<contentCategorySelected.length; j++) {
            if(contentCategorySelected[j] && contentItem.contentCategory?.id == uniqueContentCategory[j].id) {
              contentId = true;
            }
          }
          for(var grade in contentItem.classId) {
            if(grade.id == selectedGrade?[1]) {
              found = true;
              break;
            }
          }
          classId  = (found || selectedGrade?[1] ==null) ;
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
                  onChanged: (changedGrade) async {
                    selectedGrade = changedGrade as List<String>;
                    uniqueContentCategoryIds = [];
                    contentCategorySelected = [];
                    uniqueContentCategory = [];
                    apiResponse = [];
                    filteredContent = [];
                    page = 1;
                    await initializeData();
                    filterCont();
                  },
                ),
                if(uniqueContentCategory.isNotEmpty)
                  SizedBox(
                    height: 75,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: uniqueContentCategory.length,
                      itemExtent: 75,
                      itemBuilder: (context, index) {
                        final categoryItem = uniqueContentCategory[index];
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
                                filterCont();
                              },
                              child: CustomPaint(
                                painter: CategorySelectorPainter(color: contentCategorySelected[index]? getColorFromHexString(categoryItem.colorCode): appColorYellow),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Center(
                                      child: Text(
                                          categoryItem.name ?? '',
                                          style: setTextStyle(11, FontWeight.w400, contentCategorySelected[index]? Colors.white: Colors.black),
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
                          (currentContent.document != null || (currentContent.contentUrl ?? '').isNotEmpty)?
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
                                          Image.network(
                                              currentContent.thumbnail!.fileName!.contains('s3') ?
                                              currentContent.thumbnail!.fileName!:
                                              Constants.capricsUploadsAPI + currentContent.thumbnail!.fileName!,
                                              fit: BoxFit.cover) :
                                          Image.asset('assets/images/media1.png',fit: BoxFit.cover)
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Wrap(
                                        children: currentContent.classId.map((e) => Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(40), color: appColorYellow),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                            child: Text(
                                              getGradeName(e.id),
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
                                        children: currentContent.subjectId.map((e) =>
                                            Container(
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(40),
                                                  color: getColorFromHexString(e.colorCode)
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                child: Text(
                                                  getSubjectName(e.id),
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
                                            currentContent.title ?? 'TITLE',
                                            maxLines: 2,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: setTextStyle(10, FontWeight.w600),
                                          ),
                                        ),
                                        currentContent.visibility == 'Public' ?
                                        IconButton(
                                            onPressed:
                                            true?
                                            (Constants.downloadedContent.contains(currentContent.id!))? null:
                                            () async {
                                              currentDownloadingContent = currentContent.id!;
                                              setState(() {});
                                              await downloadDocumentData(context, currentContent.toJson());
                                              Constants.downloadedContent.add(currentContent.id!);
                                              SharedPreferences sf = await SharedPreferences.getInstance();
                                              sf.setStringList(Constants.downloadedContentKey, Constants.downloadedContent);
                                              currentDownloadingContent = '';
                                              setState(() {});
                                            } :
                                            (Constants.downloadedContent.contains(currentContent.id!))? null: () async {
                                              debugPrint('on tap ##### 1');
                                              currentDownloadingContent = currentContent.id!;
                                              setState(() {});
                                              String contentLink = '';
                                              if(currentContent.document != null) {
                                                if((currentContent.document!.fileName ?? '').isNotEmpty) {
                                                  contentLink =  currentContent.document?.fileName ?? '';
                                                }
                                              } else {
                                                contentLink = currentContent.contentUrl!;
                                              }
                                              debugPrint('inside init of view content $contentLink');
                                              await FileDownloader.downloadFile(
                                                  url: contentLink.contains('s3')
                                                      ? contentLink.replaceAll('%20', " ")
                                                      : '${Constants.capricsUploadsAPI}${contentLink.replaceAll('%20', " ")}',
                                                  name: "${currentContent.title}",
                                                  notificationType: NotificationType.all,
                                                  onProgress: (String? fileName, double progress) {
                                                    debugPrint('FILE fileName HAS PROGRESS $progress');
                                                  },
                                                  onDownloadCompleted: (String path) async {
                                                    Constants.downloadedContent.add(currentContent.id!);
                                                    SharedPreferences sf = await SharedPreferences.getInstance();
                                                    sf.setStringList(Constants.downloadedContentKey, Constants.downloadedContent);
                                                    debugPrint('FILE DOWNLOADED TO PATH: $path');
                                                  },
                                                  onDownloadError: (String error) {
                                                    showSnackbar(context, 'Could not find a valid link to download data!');
                                                    debugPrint('DOWNLOAD ERROR: $error');
                                                  });
                                              currentDownloadingContent = '';

                                              setState(() {});
                                              debugPrint('on tap ##### 2');
                                            },
                                            padding: const EdgeInsets.all(4),
                                            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                            constraints: const BoxConstraints(
                                              maxWidth: 25,
                                              maxHeight: 18
                                            ),
                                            icon: currentDownloadingContent != currentContent.id
                                                ? (Constants.downloadedContent.contains(currentContent.id!)
                                                ? Container(
                                                    decoration: BoxDecoration(shape: BoxShape.circle, color: appColorYellow),
                                                    child: const Icon(Icons.check, color: Colors.white, size: 18)
                                                  )
                                                :Image.asset('assets/icons/download.png', height: 20))
                                                :getCircularProgressIndicator(width: 2)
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
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }):
                Center(child: Padding(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.3),
                  child: Text('No Content Found!', style: setTextStyle(15, FontWeight.w500),),
                ),)
                ) :
                const SizedBox.shrink(),
                if(dashboardContentPaginationData!.pages >= page && filteredContent.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                        onTap: () async {
                          await initializeData();
                          filterCont();
                          // initializeData();
                        },
                        child: Container(
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(4)
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Text('View More', style: setTextStyle(12, FontWeight.w600, Colors.white),)
                        )
                    ),
                  )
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
    if(animationsHeight == 65) {
      searchController = TextEditingController(text: lastSearch);
    } else {
      lastSearch = searchController.text;
      searchController.clear();
    }
    setState(() {});
    FocusScope.of(context).unfocus();
  }
}
