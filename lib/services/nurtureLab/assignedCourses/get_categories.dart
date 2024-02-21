import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

Future<List<AssignedCoursesAllCategoriesModel>> getCategories() async {
  APICalls apiCalls =
      APICalls(path: '${APIPath.getCategories}/${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('categories: $response');
  List<AssignedCoursesAllCategoriesModel> assignedCoursesAllCategoriesModel =
      List.from(response['assignedCourses'].where((element) => element["branch"] == Constants.currentBranchId).toList())
          .map((assignedCourse) =>
              AssignedCoursesAllCategoriesModel.fromJson(assignedCourse))
          .toList();
  // debugPrint('courseCategories: ${assignedCoursesAllCategoriesModel.length}');
  return assignedCoursesAllCategoriesModel;
}
//response['assignedCourses'].where((element) => element["branch"] == Constants.currentBranchId).toList()