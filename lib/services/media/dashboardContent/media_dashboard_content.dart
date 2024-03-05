import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:flutter/material.dart';

Future getMediaDashboardContent() async {
  APICalls apiCalls = APICalls(path: APIPath.getMediaDashboardContent);
  dynamic response = await apiCalls.getData(withHeader: true);

  // return response;
  if(response['status'] == 'success') {
    List<DashboardContentModel> dashboardContent = List<DashboardContentModel>.from(response['content'].map((e) => DashboardContentModel.fromJson(e))).toList();
    List<DashboardContentModel> returnResponse = [];
    // dynamic returnResponse = [];
    debugPrint('response for return $dashboardContent');
    debugPrint('response for return $returnResponse');
    debugPrint('response for return $response');
    bool gradeFound = false, subjectFound = false;
    await getGrades().then(( value) {
      for(var item in dashboardContent) {
        gradeFound = false; subjectFound = false;
        if(item.classId == null || item.subjectId == null) {
          continue;
        }
        for(var grade in value) {
          if(grade.gradeId == item.classId?.id) {
            gradeFound = true;
          }
          for(var subject in grade.sections) {
            if(item.subjectId?.id == subject.subject?.subjectId) {
              subjectFound = true;
              break;
            }
          }
          if(gradeFound && subjectFound) {
            returnResponse.add(item);
            break;
          }
        }
      }
    });
    // response['content'] = returnResponse;
    debugPrint('response of get api: $response');
    return returnResponse;
  }
  else {
    return 'failed';
  }
}