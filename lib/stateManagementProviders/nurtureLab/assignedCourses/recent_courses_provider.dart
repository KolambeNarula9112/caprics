import 'package:caprics/services/nurtureLab/get_recent_courses.dart';
import 'package:flutter/cupertino.dart';

class RecentCoursesProvider extends ChangeNotifier {
  List<String> courseIds = [];
  List<String> get courseIdsGetter => courseIds;

  getCoursesIds() {
    getRecentCourses().then((value) {
      courseIds = value;
      notifyListeners();
    });
  }
}