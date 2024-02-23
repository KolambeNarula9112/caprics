import 'package:caprics/models/createCourseModels/created_course_model.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_all_created_courses.dart';
import 'package:flutter/cupertino.dart';

class CreatedCourseProvider extends ChangeNotifier {
  List<CreatedCourseModel> createdCourses = [];
  List<CreatedCourseModel> get createdCourseGetter => createdCourses;

  getCreatedCourses() {
    getAllCreatedCourses().then((val) {
      if(val != 'failed') {
        createdCourses = val;
      }
      notifyListeners();
    });
  }

}