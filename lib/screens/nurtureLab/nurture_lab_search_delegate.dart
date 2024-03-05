import 'package:caprics/helperFunctions/course_thumbnail_widget.dart';
import 'package:caprics/helperFunctions/get_category_widget.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/search_delegate_app_bar_theme.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NurtureLabSearchDelegate extends SearchDelegate {
  final List<CourseModel> courses;
  final List<CourseCategoryModel> categories;
  NurtureLabSearchDelegate(this.courses, this.categories);

  getCurrentCategory(id) {
    for(var category in categories) {
      if(category.id == id){
        return category;
      }
    }
  }


  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          if (query.isEmpty) {
            close(context, '');
          } else {
            query = '';
            showSuggestions(context);
          }
        },
        icon: const Icon(Icons.close, color: Colors.black,),
      )
    ];
  }


  @override
  ThemeData appBarTheme(BuildContext context) {
    return searchDelegateAppBarTheme;
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: (){
        close(context, '');
      },
      icon: SvgPicture.asset(
        'assets/icons/backArrow.svg',
        height: 18,
      ),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    List<CourseModel> suggestions = courses.where((course) {
      final input = query.toLowerCase();
      final courseName = course.name.toLowerCase();

      return courseName.contains(input);
    }).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      shrinkWrap: true,
      itemExtent: 70,
      itemBuilder: (context, index) {
        CourseModel currentCourse = suggestions[index];
        return Column(
          children: [
            GestureDetector(
              onTap: () {
                nextScreenReplacement(
                  context,
                  CourseDetails(
                    currentCourse,
                    getCategoryWidget(currentCourse.courseCategoryId, categories),
                    getCurrentCategory(currentCourse.courseCategoryId),
                  ),
                );
              },
              child: Card(
                elevation: 1,
                clipBehavior: Clip.hardEdge,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    SizedBox(
                        width: 105,
                        height: 60,
                        child:
                        courseThumbnailWidget(currentCourse.fileName.split('.').last, currentCourse.fileName, 1.77)),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Column(
                        children: [
                          Text(
                            currentCourse.name,
                            style: setTextStyle(14, FontWeight.w600),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {

    List<CourseModel> suggestions = courses.where((course) {
      final input = query.toLowerCase();
      final courseName = course.name.toLowerCase();

      return courseName.contains(input);
    }).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      shrinkWrap: true,
      itemExtent: 70,
      itemBuilder: (context, index) {
          CourseModel currentCourse = suggestions[index];
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                nextScreenReplacement(
                    context,
                    CourseDetails(
                        currentCourse,
                        getCategoryWidget(currentCourse.courseCategoryId, categories),
                        getCurrentCategory(currentCourse.courseCategoryId),
                    ),
                );
              },
                child: Card(
                  elevation: 1,
                  clipBehavior: Clip.hardEdge,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      SizedBox(
                          width: 105,
                          height: 60,
                          child:
                      courseThumbnailWidget(currentCourse.fileName.split('.').last, currentCourse.fileName, 1.77)),
                      const SizedBox(width: 5),
                      Flexible(
                          child: Column(
                            children: [
                              Text(
                                currentCourse.name,
                                style: setTextStyle(14, FontWeight.w600),
                              )
                            ],
                          ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        },
    );
  }
  
}