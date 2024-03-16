import 'package:caprics/models/viewPlannerModels/course_planner_update_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/planner_update_progress_get_create_delete.dart';
import 'package:flutter/material.dart';

class PlannerUpdateProgressProvider extends ChangeNotifier {
  bool errorWhileFetching = false;
  List<CoursePlannerUpdateProgressModel> updateProgress = [];
  List<CoursePlannerUpdateProgressModel> get plannerUpdateProgressGetter => updateProgress;

  getPlannerUpdateProgress() async {
    // updateProgress = [];
    // errorWhileFetching = false;
    getAllCoursePlannerUpdateProgress().then((value) {
      if(value != false) {
        updateProgress = value;
      }
      else {
        errorWhileFetching = true;
      }
      notifyListeners();
    });
  }
}