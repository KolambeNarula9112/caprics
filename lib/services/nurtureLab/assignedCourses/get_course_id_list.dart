import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

getCourseIdList(context) async {
  List<CourseModel> coursesList = [];
  APICalls apiCalls = APICalls(path: '${APIPath.getCategories}${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('categories: ${response['assignedCourses'][0]['bundle']['courses'][0]}');
  AssignedCoursesAllCategoriesModel assignedCoursesAllCategoriesModel = AssignedCoursesAllCategoriesModel.fromJson(response['assignedCourses'][0]);
  for(int i=0; i<assignedCoursesAllCategoriesModel.bundle.courses.length; i++){
    if(assignedCoursesAllCategoriesModel.bundle.courses[i].courseCategoryId == Constants.lessonPlanCategoryId) {
      coursesList.add(assignedCoursesAllCategoriesModel.bundle.courses[i]);
    }
  }
  // debugPrint(
  //     'courseCategories: ${assignedCoursesAllCategoriesModel.bundle.courseCategoryIds[0].name}');
  return coursesList;
}