import 'package:caprics/models/viewPlannerModels/course_planner_update_progress.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/viewPlanner/planner_update_progress_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future getAllCoursePlannerUpdateProgress() async {
  APICalls apiCalls = APICalls(path: APIPath.getAllCoursePlannerUpdateProgress);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get planner update progress: $response');
  if(response['success']) {
    List<CoursePlannerUpdateProgressModel> coursePlannerUpdateProgressModel = List<CoursePlannerUpdateProgressModel>.from(response['data'].map((e) => CoursePlannerUpdateProgressModel.fromJson(e))).toList();
    // debugPrint('response of get planner update progress: $coursePlannerUpdateProgressModel');
    return coursePlannerUpdateProgressModel;
  } else {
    return false;
  }
}

Future<bool> markCoursePlannerProgressComplete(context, coursePlannerId, descriptionId, sectionId) async {
  var jsonBody = {
    "coursePlannerId": coursePlannerId,
    "descriptionId": descriptionId,
    "sectionId": sectionId
  };
  APICalls apiCalls = APICalls(path: APIPath.createCoursePlannerUpdateProgress, body: jsonBody);
  dynamic response = await apiCalls.postData(withHeader: true);
  debugPrint('response of create planner update progress: $response');
  if(response['success']) {
    Provider.of<PlannerUpdateProgressProvider>(context, listen: false).getPlannerUpdateProgress();
    return true;
  } else {
    return false;
  }
}

Future<bool> deleteCoursePlannerProgressComplete(context, id) async{
  APICalls apiCalls = APICalls(path: '${APIPath.deleteCoursePlannerUpdateProgress}/$id', body: {});
  dynamic response = await apiCalls.deleteData(withHeader: true);
  debugPrint('response of delete: $response');
  if(response['success']) {
    Provider.of<PlannerUpdateProgressProvider>(context, listen: false).getPlannerUpdateProgress();
    return true;
  } else {
    return false;
  }
}