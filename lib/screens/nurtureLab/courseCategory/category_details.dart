import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/screens/nurtureLab/courseCategory/course_details.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/courseCategory/get_grade_and_subject_name.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../models/categoryModels/course_category.dart';
import '../../../utility/constants.dart';

class CategoryDetails extends StatefulWidget {
  final List<CourseModel> courses;
  final CourseCategoryModel currentCategory;
  final List<CourseCategoryModel> categories;
  final String currentBranchId;
  const CategoryDetails(
      {required this.courses,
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
  // String gradeName = 'GRADE_NAME', subjectName = 'SUBJECT_NAME';
  String selectedGrade = 'Class', selectedSubject = 'Subject';
  List<String> gradeList = ['Class'];
  List<String> subjectList = ['Subject'];

  @override
  void initState() {
    // getCategoryWiseCourses();
    super.initState();
    courses = widget.courses;
    for (int i = 0; i < courses.length; i++) {
      if (!gradeList.contains(courses[i].gradeId.name)) {
        gradeList.add(courses[i].gradeId.name);
      }
    }
  }

  Color getColorFromHexString(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) {
      buffer.write("ff");
    }
    buffer.write(hexString.replaceFirst("#", ""));
    Color returnColor = Color(int.parse(buffer.toString(), radix: 16));
    // debugPrint("Return Color $returnColor");
    return returnColor;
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

  // getCategoryWiseCourses() {
  //   // courses = [];
  //   // classList = [];
  //   // subjectList = [];
  // for (int i = 0; i < widget.courses.length; i++) {
  //   var course = courses
  //       .firstWhere((itemToCheck) => itemToCheck.id == widget.courses[i].id);
  //   print("COURSE : $course");
  //   if (widget.courses[i].courseCategoryId == widget.categoryId) {
  //     // if (course.length > 0) courses.add(widget.courses[i]);
  //   }
  // }
  // }

  @override
  Widget build(BuildContext context) {
    final List<CourseModel> filteredCourses = [...courses];
    subjectList = ['Subject'];
    if (selectedGrade != 'Class') {
      filteredCourses.removeWhere((element) {
        return element.gradeId.name != selectedGrade;
      });
      for (int i = 0; i < filteredCourses.length; i++) {
        if (!subjectList.contains(filteredCourses[i].subjectId.name) &&
            filteredCourses[i].gradeId.name == selectedGrade) {
          subjectList.add(filteredCourses[i].subjectId.name);
        }
      }
    } else {
      for (int i = 0; i < filteredCourses.length; i++) {
        if (!subjectList.contains(filteredCourses[i].subjectId.name)) {
          subjectList.add(filteredCourses[i].subjectId.name);
        }
      }
    }
    if (selectedSubject != 'Subject') {
      filteredCourses.removeWhere((element) {
        return element.subjectId.name != selectedSubject;
      });
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, widget.currentCategory.name,
                search: true)
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 9,
                        child: DropdownButtonFormField(
                          isExpanded: true,
                          value: selectedGrade,
                          menuMaxHeight: 150,
                          hint: Text(
                            'Class',
                            style: setTextStyle(
                                12.0, FontWeight.w700, Colors.grey),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down),
                          items: gradeList.map((String item) {
                            return DropdownMenuItem(
                                value: item,
                                child: Text(
                                  item,
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (String? grade) {
                            setState(() {
                              selectedGrade = grade!;
                              selectedSubject = 'Subject';
                            });
                          },
                          decoration: textInputDecoration.copyWith(),
                        ),
                      ),
                      const Expanded(flex: 1, child: SizedBox()),
                      Expanded(
                        flex: 9,
                        child: DropdownButtonFormField(
                          isExpanded: true,
                          value: selectedSubject,
                          menuMaxHeight: 150,
                          hint: Text(
                            'Subject',
                            style: setTextStyle(
                                12.0, FontWeight.w700, Colors.grey),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down),
                          items: subjectList.map((String item) {
                            return DropdownMenuItem(
                                value: item,
                                child: Text(
                                  item,
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (String? subject) {
                            setState(() {
                              selectedSubject = subject!;
                            });
                          },
                          decoration: textInputDecoration.copyWith(),
                        ),
                      )
                    ],
                  ),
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
                        return GestureDetector(
                          onTap: () {
                            nextScreen(
                              context,
                              CourseDetails(
                                  filteredCourses[index],
                                  getCategoryWidget(
                                      filteredCourses[index].courseCategoryId),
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
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.network(
                                            Constants.capricsUploadsAPI +
                                                filteredCourses[index].fileName,
                                            fit: BoxFit.fill,
                                          ),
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
                                              filteredCourses[index]
                                                  .gradeId
                                                  .name,
                                              style: setTextStyle(
                                                  10, FontWeight.w500),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 10,
                                        left: 10,
                                        child: getCategoryWidget(
                                            filteredCourses[index]
                                                .courseCategoryId),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  filteredCourses[index].name,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: setTextStyle(
                                                      14, FontWeight.w600),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/duration.svg',
                                                height: 16,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text(
                                                  '${filteredCourses[index].durationValue} ${filteredCourses[index].durationUnit}',
                                                  style: setTextStyle(
                                                      11, FontWeight.w400)),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            26),
                                                    color: getColorFromHexString(
                                                        filteredCourses[index]
                                                            .subjectId
                                                            .colorCode) //const Color.fromRGBO(141, 205, 251, 1)
                                                    ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 2),
                                                child: Text(
                                                  filteredCourses[index]
                                                      .subjectId
                                                      .name,
                                                  style: setTextStyle(
                                                      10, FontWeight.w500),
                                                ),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  (index % 2) == 0
                                                      ? const ImageIcon(
                                                          AssetImage(
                                                              'assets/icons/loop.png'),
                                                          color: Color.fromRGBO(
                                                              155, 155, 155, 1),
                                                        )
                                                      : ImageIcon(
                                                          const AssetImage(
                                                              'assets/icons/loopDone.png'),
                                                          color: appColorYellow,
                                                        ),
                                                  const SizedBox(width: 3),
                                                  CircularPercentIndicator(
                                                    radius: 14.0,
                                                    lineWidth: 3.0,
                                                    percent: 0.50,
                                                    center: Text(
                                                      "50%",
                                                      style: setTextStyle(
                                                          10,
                                                          FontWeight.w500,
                                                          appColorGreen),
                                                    ),
                                                    progressColor:
                                                        appColorGreen,
                                                    backgroundColor:
                                                        const Color.fromRGBO(
                                                            155, 155, 155, 1),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ])),
                              ],
                            ),
                          ),
                        );
                      }),
                  const SizedBox(height: 10)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
