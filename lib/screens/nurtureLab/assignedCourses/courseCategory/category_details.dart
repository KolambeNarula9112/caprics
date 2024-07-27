import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/course_thumbnail_widget.dart';
import 'package:caprics/helperFunctions/get_category_widget.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/nurtureLab/assign_to_class.dart';
import 'package:caprics/widgets/buttons/download_course_button.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  final List<CourseModel> courses, searchDelegateCourses;
  final CourseCategoryModel currentCategory;
  final List<CourseCategoryModel> categories;
  final List<GradeModel> grades;
  const CategoryDetails({
    required this.courses,
    required this.searchDelegateCourses,
    required this.currentCategory,
    required this.categories,
    required this.grades,
    super.key});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late final List<CourseModel> courses;
  ExpandableController expandableController = ExpandableController();
  TextEditingController searchController = TextEditingController();
  List<String>? selectedGrade, selectedSubject ;
  List<String> uniqueGradeIds = [], uniqueSubjectIds = [];
  List<List<String>> gradeList = [], subjectList = [];
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];
  List<CourseModel> filteredCourses = [];
  late CourseProgressDetailsProvider courseProgressDetailsModel;

  @override
  void initState() {
    super.initState();
    courses = widget.courses;
    courseProgressDetailsModel = Provider.of<CourseProgressDetailsProvider>(context, listen: false);
    courseProgressDetailsModel.addCourses(widget.courses);
    courseProgressDetailsModel.getProgressOfCourse();

    for(var grade in widget.grades) {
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

    selectedGrade = (gradeList.isNotEmpty)? gradeList[0] : selectedGrade;
    selectedSubject = (subjectList.isNotEmpty)? subjectList[0] : selectedSubject;
    filterCourses();
    setState(() {});
  }

  filterCourses() {
    filteredCourses = [];
    for (int i = 0; i < courses.length; i++) {
      if (courses[i].gradeId.id == selectedGrade?[1]) {
        if (courses[i].subjectId.id == selectedSubject?[1]) {
          filteredCourses.add(courses[i]);
        }
      }
    }
    searchController.clear();
    // debugPrint('##### $selectedGrade $gradeList // len ${gradeList.length}');
    setState(() {});
  }

  getGradeName(gradeId) {
    for(var grade in gradeList) {
      if(grade[1] == gradeId) {
        return grade[0];
      }
    }
    return 'Grade Name';
  }

  getSectionId(gradeId) {
    for(var grade in widget.grades) {
      if(grade.gradeId == gradeId) {
        return grade.id;
      }
    }
    return 'Section-Id';
  }

  getCourseCategoryObject(id) {
    Map<String, dynamic> category = {};
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        category['categoryName'] = widget.categories[i].name;
        category['iconPath'] =  widget.categories[i].logo;
        category['colorCode'] = widget.categories[i].colorCode;
        return category;
      }
    }
    return category;
  }

  getTopicAliases(id) {
    List<String> aliases = [];
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        aliases.add(widget.categories[i].topicAliasSingular);
        aliases.add(widget.categories[i].topicAliasPlural);
        break;
      }
    }
    return aliases;
  }

  @override
  Widget build(BuildContext context) {

    courseProgressList = context.watch<CourseProgressDetailsProvider>().courseProgressListGetter;
    for(CourseProgressModel courseProgress in courseProgressList) {
      List progress = [0,0];
      for(int i=0; i<(courseProgress.courseProgress?.length ?? 0); i++) {
        progress[0] += courseProgress.courseProgress?[i].progress?[0];
        progress[1] += courseProgress.courseProgress?[i].progress?[1];
      }
      overallCourseProgress.add({courseProgress.courseId!: progress});
      setState(() {});
    }

    return Consumer<CourseProgressDetailsProvider>(
        builder: (context, value, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: CustomScrollView(
                slivers: [
                  getBackButtonSliverAppBar(context, widget.currentCategory.name, searchDelegate: true, courses: widget.searchDelegateCourses, categories: widget.categories),
                  // SliverToBoxAdapter(
                  //   child:
                  //       Padding(
                  //         padding: const EdgeInsets.only(left: 15, right:15, bottom: 10),
                  //         child: TextFormField(
                  //           onChanged: (searchInput){
                  //             filteredCourses = courses.where((course) =>
                  //             (course.name.toLowerCase().contains(searchInput.toLowerCase())
                  //                 && (course.gradeId.id == selectedGrade?[1])
                  //                 && (course.subjectId.id == selectedSubject?[1])
                  //             )
                  //             ).toList();
                  //             setState(() {});
                  //           },
                  //           controller: searchController,
                  //           decoration: searchTextInputDecoration.copyWith(
                  //             contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  //             hintText: 'Search...',
                  //             hintStyle: setTextStyle(14, FontWeight.w400),
                  //             suffixIcon: const Padding(
                  //               padding: EdgeInsets.only(
                  //                   top: 12, bottom: 12, right: 20),
                  //               child: ImageIcon(
                  //                   AssetImage('assets/icons/search.png')),
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  // ),
                  SliverAppBar(
                    pinned: true,
                    surfaceTintColor: Colors.white,
                    backgroundColor: Colors.white,
                    automaticallyImplyLeading: false,
                    title: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 12,
                            child: DropdownButton2(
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
                                selectedGrade = changedGrade as List<String>;
                                filterCourses();
                              },
                            ),
                          ),
                          const Expanded(flex: 1, child: SizedBox()),
                          Expanded(
                            flex: 12,
                            child: DropdownButton2(
                              isExpanded: true,
                              underline: Container(),
                              value: selectedSubject,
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
                              items: subjectList.map((subject) {
                                return DropdownMenuItem(
                                    value: subject,
                                    child: Text(
                                      subject[0],
                                      style: setTextStyle(14.0, FontWeight.w400),
                                    ));
                              }).toList(),
                              onChanged: (changedSubject) {
                                selectedSubject = changedSubject as List<String>;
                                filterCourses();
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  filteredCourses.isEmpty?
                  SliverToBoxAdapter(child: Center(child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text('No courses available!', style: setTextStyle(18, FontWeight.w500),),
                  ))):
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        const SizedBox(height: 15),
                        GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 5,
                                childAspectRatio: 0.7),
                            itemCount: filteredCourses.length,
                            itemBuilder: (context, index) {
                              List progress = [0,1];
                              for(Map<String, List> element in overallCourseProgress) {
                                if(element.keys.first == filteredCourses[index].id) {
                                  progress = element[element.keys.first]!;
                                  break;
                                }
                              }
                              return GestureDetector(
                                onTap: () {
                                  nextScreen(
                                    context,
                                    CourseDetails(
                                        filteredCourses[index],
                                        getCategoryWidget(filteredCourses[index].courseCategoryId, widget.categories),
                                        widget.currentCategory),
                                  );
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
                                                child: courseThumbnailWidget(
                                                    filteredCourses[index].fileName.split('.').last, filteredCourses[index].fileName, 1.4)
                                              ),
                                            ),
                                            Positioned(
                                              top: 10,
                                              left: 10,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(40),
                                                    color: appColorYellow),
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 5, vertical: 2),
                                                  child: Text(
                                                    getGradeName(filteredCourses[index].gradeId.id),
                                                    style: setTextStyle(10, FontWeight.w500),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              bottom: 10,
                                              left: 10,
                                              child: getCategoryWidget(filteredCourses[index].courseCategoryId, widget.categories),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    filteredCourses[index].name,
                                                    style: setTextStyle(14, FontWeight.w600),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 3),
                                            if(filteredCourses[index].durationValue>0)
                                            Row(
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/icons/duration.svg',
                                                  height: 16,
                                                ),
                                                const SizedBox(width: 5),
                                                Text(
                                                    '${filteredCourses[index].durationValue} ${filteredCourses[index].durationUnit}',
                                                    style: setTextStyle(11, FontWeight.w400)
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 3),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(26),
                                                      color: getColorFromHexString(filteredCourses[index].subjectId.colorCode)
                                                  ),
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                  child: Text(
                                                    selectedSubject![0],
                                                    style: setTextStyle(10, FontWeight.w500),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              crossAxisAlignment: CrossAxisAlignment.end,
                                              children: [
                                                // (index % 2) == 0 ?
                                                // const ImageIcon(
                                                //   AssetImage('assets/icons/loop.png'),
                                                //   color: Color.fromRGBO(155, 155, 155, 1),
                                                // ):
                                                // ImageIcon(
                                                //   const AssetImage('assets/icons/loopDone.png'),
                                                //   color: appColorYellow,
                                                // ),
                                                if(!Constants.prod)
                                                DownloadCourseButton(
                                                    courseId: filteredCourses[index].id,
                                                    gradeName: getGradeName(filteredCourses[index].gradeId.id),
                                                    subjectName: selectedSubject![0],
                                                    subjectColorCode: filteredCourses[index].subjectId.colorCode,
                                                    courseCategory: getCourseCategoryObject(filteredCourses[index].courseCategoryId),
                                                    topicDurationAliases: getTopicAliases(filteredCourses[index].courseCategoryId)
                                                ),
                                                const SizedBox(width: 3),
                                                getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
                                              ],
                                            ),
                                            if(widget.currentCategory.isAssignedToStudents)
                                              Padding(
                                                padding: const EdgeInsets.only(top: 10, bottom: 5),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        showAssignToClassBottomSheet(context,
                                                            filteredCourses[index].gradeId.id,
                                                            filteredCourses[index].id, filteredCourses[index].name,
                                                            filteredCourses[index].bundleId
                                                        );
                                                      },
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(20),
                                                            color: Colors.black
                                                        ),
                                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                        child: Text(
                                                          'Assign',
                                                          style: setTextStyle(15, FontWeight.w500, Colors.white),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                        const SizedBox(height: 10)
                      ],
                    ),
                  )
                ],
              ),
            )
          );
        },
    );

  }
}
