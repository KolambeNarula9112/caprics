import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:flutter/material.dart';

class AssignedCoursesAllCategoriesModel{
  AssignedCoursesAllCategoriesModel({
    required this.id,
    required this.branch,
    required this.bundle,
  });

  late final String id;
  late final String branch;
  late final BundleModel bundle;

  AssignedCoursesAllCategoriesModel.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 1');
    id = json['_id'];
    branch = json['branch'];
    bundle = BundleModel.fromJson(json['bundle']);
    // debugPrint('exit 1');
  }
}

class BundleModel{
  late final String id;
  late final String name;
  late final List<CourseCategoryModel> courseCategoryIds;
  late final List<CourseModel> courses;

  BundleModel({
    required this.id,
    required this.name,
    required this.courses,
    required this.courseCategoryIds
  });

  BundleModel.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 2');
    id = json['_id'];
    name = json['name'];
    courses = List.from(json['courses']).map((e) => CourseModel.fromJson(e)).toList();
    courseCategoryIds = List.from(json['courseCategoryId']).map((e) => CourseCategoryModel.fromJson(e)).toList();
    // debugPrint('exit 2');
  }
}

