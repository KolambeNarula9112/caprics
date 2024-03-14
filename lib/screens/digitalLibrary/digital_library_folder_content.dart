import 'dart:convert';

import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/digitalLibraryModels/digital_library_folder_content.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/sub_topic_details.dart';
import 'package:caprics/services/digitalLibraryService/get_digital_library_folder_content.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/not_found_alert_dialog.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DigitalLibraryFolderContent extends StatefulWidget {
  final String id, title;
  const DigitalLibraryFolderContent({
    super.key,
    required this.id,
    required this.title
  });

  @override
  State<DigitalLibraryFolderContent> createState() => _DigitalLibraryFolderContentState();
}

class _DigitalLibraryFolderContentState extends State<DigitalLibraryFolderContent> {

  late Future<DigitalLibraryFolderContentModel> folderContentFuture;
  List<FolderContentData>? filteredContent;

  late List<GradeModel> grades;
  double animationsHeight = 0;
  TextEditingController searchController = TextEditingController();
  bool gradesFetched =false, dataFetched = false;
  String lastSearch = '';
  List<String>? selectedGrade;
  List<String> uniqueGradeIds = [];
  List<List<String>> gradeList = [];
  late DigitalLibraryFolderContentModel preparatoryNotesModels;

  @override
  void initState() {
    super.initState();
    folderContentFuture = getDigitalLibraryFolderContent(folderId: widget.id);
    getDigitalLibraryFolderContent(folderId: widget.id).then((value) {
      preparatoryNotesModels = value;
      dataFetched = true;
      setState(() {});
      filterCont();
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
      debugPrint('in grade@@: ${uniqueGradeIds} // $value');
    });
  }

  filterCont({search = ''}) {
    filteredContent = preparatoryNotesModels.data!.where((notesItem) {
      debugPrint('### ${selectedGrade}');
      debugPrint('### ${notesItem.classCat?.id}');
      return ((notesItem.classCat?.id == selectedGrade?[1] || selectedGrade == null) &&
                (notesItem.name ?? '').toLowerCase().contains(search.toString().toLowerCase()));

    }).toList();
    setState(() {
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, widget.title, back: true, search: true, searchFunction: searchFunction),
      body: SafeArea(
        child: dataFetched?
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
                    //  print('idd@@${ selectedGrade?[1]}');

                    });
                    filterCont();
                  },
                ),
                const SizedBox(height: 10,),
                FutureBuilder<DigitalLibraryFolderContentModel>(
                    future: folderContentFuture,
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
                       // preparatoryNotes = snapshot.data;
                        final notesDetails = snapshot.data;
                        return Column(
                          children: [
                            if(notesDetails!.data!.isNotEmpty)
                              Padding(
                                padding:const EdgeInsets.symmetric(vertical: 10),
                                child: (filteredContent ?? []).isNotEmpty?
                                GridView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 10,
                                        mainAxisSpacing: 5,
                                        childAspectRatio: 0.8
                                    ),
                                    itemCount: filteredContent?.length,
                                    itemBuilder: (context, index) {
                                      final gradeItem = filteredContent?[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          // debugPrint('content: ${jsonDecode(gradeItem?.contents ?? '').runtimeType}');
                                          if(jsonDecode(gradeItem?.contents ?? '').isNotEmpty) {
                                            SubTopicModel subtopic = await toSubtopicModelJsonObject(jsonDecode(gradeItem?.contents ?? ''));
                                            nextScreen(context, SubTopicDetails(null, gradeItem?.name ?? '', subtopic, () {}, viewOnly: true,));
                                          } else {
                                            showNotFoundAlertDialog(context, 'There\'s no content available for this planner!', 1);
                                          }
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
                                                        child: Image.network(
                                                          Constants.capricsUploadsAPI + ('${gradeItem?.image}'),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }):
                                Center(child: Text('No Content Found!', style: setTextStyle(15, FontWeight.w500),),),
                              ),

                            if (notesDetails.data!.isEmpty)
                              SizedBox(
                                height: 100,
                                child: Center(
                                  child: Text('No content is available!',
                                    style: setTextStyle(15, FontWeight.w600),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }
                      else{
                        return Container();
                      }
                    },
                ),
              ],
            ),
          ),
        ):
        Center(child: getCircularProgressIndicator()),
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

  toSubtopicModelJsonObject(contents) {
    List tabs = [];
    for(int i=0; i< contents.length; i++) {
      List pages = [];
      debugPrint('tab ${contents[i]}');
      for(int j=0; j< contents[i]['plannerContent'].length; j++) {
        var pageMap = {
          "_id": contents[i]['plannerContent'][j]['_id'],
          "tabId": contents[i]['plannerContent'][j]['pTabId'],
          "type": contents[i]['plannerContent'][j]['type'],
          "content": contents[i]['plannerContent'][j]['content'],
          "priorityOrder": contents[i]['plannerContent'][j]['priorityOrder'],
        };
        pages.add(pageMap);
      }


      var map = {
        "_id": contents[i]["_id"],
        "name": contents[i]["name"],
        "page": pages
      };
      tabs.add(map);

    }

    var jsonObject = {
      "_id": "ID",
      "name": "NAME",
      "description": "DESCRIPTION",
      "tabs": tabs
    };
    // debugPrint('here in toSubtopicModelJsonObject: $jsonObject');
    SubTopicModel subTopicModel = SubTopicModel.fromJson(jsonObject);
    return subTopicModel;
    debugPrint("subtopic: $subTopicModel");
  }
}

