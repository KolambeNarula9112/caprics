import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

getCategories(context) async {
  APICalls apiCalls =
      APICalls(path: '${APIPath.getCategories}${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('categories: ${response['assignedCourses'][0]['bundle']['courses'][0]}');
  try {
    AssignedCoursesAllCategoriesModel assignedCoursesAllCategoriesModel =
        AssignedCoursesAllCategoriesModel.fromJson(
            response['assignedCourses'][0]);
    // debugPrint(
    //     'courseCategories: ${assignedCoursesAllCategoriesModel.bundle.courseCategoryIds[0].name}');
    return assignedCoursesAllCategoriesModel;
  } catch (e, stacktrace) {
    print("ERRR $e $stacktrace");
  }
}
