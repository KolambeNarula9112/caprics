import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/stateManagementProviders/course_progress_details_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/assign_to_class.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/pod_video_player.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  final List<CourseModel> courses;
  final CourseCategoryModel currentCategory;
  final List<CourseCategoryModel> categories;
  final String currentBranchId;
  const CategoryDetails({
    required this.courses,
    required this.currentCategory,
    required this.categories,
    required this.currentBranchId,
    super.key});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late final List<CourseModel> courses;
  ExpandableController expandableController = ExpandableController();
  String selectedGrade = 'Class', selectedSubject = 'Subject';
  List<String> gradeList = ['Class'];
  List<String> subjectList = ['Subject'];
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];
  List<CourseModel> filteredCourses = [];
  late CourseProgressDetailsProvider courseProgressDetailsModel;
  List<PodPlayerController> podControllers =[];

  @override
  void initState() {
    super.initState();
    courses = widget.courses;
    courseProgressDetailsModel = Provider.of<CourseProgressDetailsProvider>(context, listen: false);
    courseProgressDetailsModel.addCourses(widget.courses);
    courseProgressDetailsModel.getProgressOfCourse();


    for (int i = 0; i < courses.length; i++) {
      if (!gradeList.contains(courses[i].gradeId.name)) {
        gradeList.add(courses[i].gradeId.name);
      }
      if (!subjectList.contains(courses[i].subjectId.name)) {
        subjectList.add(courses[i].subjectId.name);
      }
    }
    selectedGrade = (gradeList.length!=1)? gradeList[1] : 'Class';
    selectedSubject = (subjectList.length!=1)? subjectList[1] : 'Subject';
    filterCourses();
    setState(() {});
  }

  getCategoryWidget(String id) {
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: getColorFromHexString(widget.categories[i].colorCode)),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.network(
                    Constants.capricsUploadsAPI + widget.categories[i].logo,
                    fit: BoxFit.cover,
                    height: 15,
                  ),
                ),
              ),
              // Container(
              //   decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       color:
              //           getColorFromHexString(widget.categories[i].colorCode)),
              //   height: 25,
              //   padding: const EdgeInsets.all(5),
              //   child: Image.network(
              //     Constants.capricsUploadsAPI + widget.categories[i].logo,
              //     fit: BoxFit.cover,
              //   ),
              // ),
              const SizedBox(
                width: 3,
              ),
              Text(
                widget.categories[i].name,
                style: setTextStyle(10, FontWeight.w500),
              ),
              const SizedBox(
                width: 5,
              )
            ],
          ),
        );
      }
    }
    return const SizedBox.shrink();
  }

  getCourseContentPreviewWidget(dataType, fileName) {
    switch(dataType) {
      case 'png':
      case 'jpeg':
      case 'jpg':
      case 'gif':
        return Image.network(
          Constants.capricsUploadsAPI + fileName,
          fit: BoxFit.cover,
        );
      case 'mp4':
        PodPlayerController podPlayerController = initializePodPlayer('Network', fileName, false);
        return PodVideoPlayerWidget(
            podPlayerController: podPlayerController
        );
    }
  }

  filterCourses() {
    filteredCourses = [];
    for (int i = 0; i < courses.length; i++) {
      if (selectedGrade == 'Class' ||
          courses[i].gradeId.name == selectedGrade) {
        if (selectedSubject == 'Subject' ||
            courses[i].subjectId.name == selectedSubject) {
          filteredCourses.add(courses[i]);
        }
      }
    }
    setState(() {});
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
    }

    return Consumer<CourseProgressDetailsProvider>(
        builder: (context, value, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: CustomScrollView(
                slivers: [
                  getBackButtonSliverAppBar(context, widget.currentCategory.name),
                  SliverAppBar(
                    pinned: true,
                    surfaceTintColor: Colors.white,
                    backgroundColor: Colors.white,
                    automaticallyImplyLeading: false,
                    title: Row(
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
                                  borderRadius: BorderRadius.circular(50),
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
                                    grade,
                                    style: setTextStyle(14.0, FontWeight.w400),
                                  ));
                            }).toList(),
                            onChanged: (changedGrade) {
                              selectedGrade = changedGrade as String;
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
                                  borderRadius: BorderRadius.circular(50),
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
                                    subject,
                                    style: setTextStyle(14.0, FontWeight.w400),
                                  ));
                            }).toList(),
                            onChanged: (changedSubject) {
                              selectedSubject = changedSubject as String;
                              filterCourses();
                            },
                          ),
                        )
                      ],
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
                                }
                              }
                              return GestureDetector(
                                onTap: () {
                                  nextScreen(
                                    context,
                                    CourseDetails(
                                        filteredCourses[index],
                                        getCategoryWidget(filteredCourses[index].courseCategoryId),
                                        widget.currentCategory,
                                        widget.currentBranchId),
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
                                                child: getCourseContentPreviewWidget(
                                                  filteredCourses[index].fileName.split('.').last, filteredCourses[index].fileName)
                                                // Image.network(
                                                //   Constants.capricsUploadsAPI + filteredCourses[index].fileName,
                                                //   fit: BoxFit.cover,
                                                // ),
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
                                                    filteredCourses[index].gradeId.name,
                                                    style: setTextStyle(10, FontWeight.w500),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              bottom: 10,
                                              left: 10,
                                              child: getCategoryWidget(filteredCourses[index].courseCategoryId),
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
                                                    maxLines: 2,
                                                    overflow:
                                                    TextOverflow.ellipsis,
                                                    style: setTextStyle(14, FontWeight.w600),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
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
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(26),
                                                      color: getColorFromHexString(filteredCourses[index].subjectId.colorCode)
                                                  ),
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                  child: Text(
                                                    filteredCourses[index].subjectId.name,
                                                    style: setTextStyle(10, FontWeight.w500),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    (index % 2) == 0 ?
                                                    const ImageIcon(
                                                      AssetImage('assets/icons/loop.png'),
                                                      color: Color.fromRGBO(155, 155, 155, 1),
                                                    ):
                                                    ImageIcon(
                                                      const AssetImage('assets/icons/loopDone.png'),
                                                      color: appColorYellow,
                                                    ),
                                                    const SizedBox(width: 3),
                                                    getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
                                                  ],
                                                ),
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
                                                        showAssignToClassBottomSheet(context, filteredCourses[index].id, widget.currentBranchId, filteredCourses[index].name);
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
