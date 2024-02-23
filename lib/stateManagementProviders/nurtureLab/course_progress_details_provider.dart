import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/services/studentProgress/get_course_progress.dart';
import 'package:flutter/material.dart';

class CourseProgressDetailsProvider extends ChangeNotifier {
  List<CourseProgressModel> courseProgressList = [];
  List<CourseProgressModel> get courseProgressListGetter => courseProgressList;
  List<CourseModel> courses = [];

  addCourses(List<CourseModel> coursesList) {
    courses = coursesList;
  }

  getProgressOfCourse() async{
    courseProgressList = [];
    Future.wait(
        courses.map((e) => getCourseProgress(e.id)).
        toList()).then((value) {
      courseProgressList = value;
      // debugPrint('inside course progress : $courseProgressList');
      notifyListeners();
    });
  }
}