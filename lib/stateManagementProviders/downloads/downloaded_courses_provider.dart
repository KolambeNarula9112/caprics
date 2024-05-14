import 'dart:convert';

import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DownloadedCoursesProvider extends ChangeNotifier {
  List<DownloadedCourse> downloadedCourses = [];
  bool tapped = false;
  String downloadingCourseId = '';

  setTapped(val, id) {
    tapped = val;
    downloadingCourseId = id;
    notifyListeners();
  }


  getDownloadedCourses() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.getString(Constants.downloadedCoursesKey) != null) {
      var courses = sharedPreferences.get(Constants.downloadedCoursesKey);
      downloadedCourses = List.from(jsonDecode(courses as String)).map((e) => DownloadedCourse.fromJson(e)).toList();
      notifyListeners();
    }
  }
}