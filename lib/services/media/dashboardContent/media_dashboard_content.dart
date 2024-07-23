import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:flutter/material.dart';

Future getMediaDashboardContent(List<GradeModel> allGrades,
    {int page = 0, List<Map<String, bool>> selectedGrades = const []}) async {
  String apiPath =
      '${APIPath.getMediaDashboardContent}&page=$page&limit=50';

  if(selectedGrades.isEmpty) {
    for (var grade in allGrades) {
      if (!apiPath.contains(grade.gradeId)) {
        apiPath += '&classId=${grade.gradeId}';
      }
    }
  } else {
    for(var grade in selectedGrades) {
      if(grade.values.first) {
        apiPath += '&classId=${grade.keys.first}';
      }
    }
  }
  for (var grade in allGrades) {
    for (var subject in grade.sections) {
      if (!apiPath.contains(subject.subject?.subjectId ?? '')) {
        apiPath += '&subjectId=${subject.subject?.subjectId}';
      }
    }
  }
  debugPrint('!@#!@#!@# $apiPath');

  APICalls apiCalls = APICalls(path: apiPath);
  dynamic response = await apiCalls.getData(withHeader: true);

  if (response['status'] == 'success') {
    DashboardContentPaginationDataModel dashboardContentPaginationData =
        DashboardContentPaginationDataModel.fromJson(response['pagination']);
    // debugPrint('dashboardContentPaginationData ${dashboardContentPaginationData.toJson()}');
    List<DashboardContentModel> dashboardContent =
        List<DashboardContentModel>.from(response['content']
            .map((e) => DashboardContentModel.fromJson(e))).toList();
    // debugPrint('length of fetched data ${dashboardContent.length}');
    List<DashboardContentModel> returnResponse = [];
    bool gradeFound = false, subjectFound = false;
    await getGrades().then((value) {
      for (var item in dashboardContent) {
        gradeFound = false;
        subjectFound = false;
        if (item.classId.isEmpty || item.subjectId.isEmpty) {
          continue;
        }
        for (var grade in value) {
          for (var gradeIdGrade in item.classId) {
            if (grade.gradeId == gradeIdGrade.id) {
              gradeFound = true;
              break;
            }
          }
          for (var subjectIdSubject in item.subjectId) {
            for (var subject in grade.sections) {
              if (subjectIdSubject.id == subject.subject?.subjectId) {
                subjectFound = true;
                break;
              }
            }
            if (subjectFound) {
              break;
            }
          }
          if (gradeFound && subjectFound) {
            returnResponse.add(item);
            break;
          }
        }
      }
    });
    returnResponse.removeWhere((element) =>
        (!(element.includeInDigitalLibrary ?? false) ||
            !(element.accessibility?.contains('Instructors') ?? false)));
    debugPrint('response of get api: $response');
    debugPrint('response of get api: $returnResponse');
    return [returnResponse, dashboardContentPaginationData];
  } else {
    return 'failed';
  }
}
