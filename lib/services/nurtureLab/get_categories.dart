import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

getCategories(context) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getCategories}${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('categories: $response');
  // List<CourseCategoryModel> courseCategories = CourseCategoryModel.fromJson(response[''])
}