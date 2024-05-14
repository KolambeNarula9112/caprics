import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';

Future getMediaDashboardContent() async {
  APICalls apiCalls = APICalls(path: APIPath.getMediaDashboardContent);
  dynamic response = await apiCalls.getData(withHeader: true);

  if(response['status'] == 'success') {
    List<DashboardContentModel> dashboardContent = List<DashboardContentModel>.from(response['content'].map((e) => DashboardContentModel.fromJson(e))).toList();
    List<DashboardContentModel> returnResponse = [];
    bool gradeFound = false, subjectFound = false;
    await getGrades().then(( value) {
      for(var item in dashboardContent) {
        gradeFound = false; subjectFound = false;
        if(item.classId.isEmpty || item.subjectId.isEmpty) {
          continue;
        }
        for(var grade in value) {
          for(var gradeIdGrade in item.classId) {
            if(grade.gradeId == gradeIdGrade.id) {
              gradeFound = true;
              break;
            }
          }
          // if(grade.gradeId == item.classId?.id) {
          //   gradeFound = true;
          // }
          for(var subjectIdSubject in item.subjectId) {
            for(var subject in grade.sections) {
              if(subjectIdSubject.id == subject.subject?.subjectId) {
                subjectFound = true;
                break;
              }
            }
            if(subjectFound) {
              break;
            }
          }
          // for(var subject in grade.sections) {
          //   if(item.subjectId?.id == subject.subject?.subjectId) {
          //     subjectFound = true;
          //     break;
          //   }
          // }
          if(gradeFound && subjectFound) {
            returnResponse.add(item);
            break;
          }
        }
      }
    });
    returnResponse.removeWhere((element) => ((element.includeInDigitalLibrary ?? false) == false));
    // debugPrint('response of get api: $response');
    return returnResponse;
  }
  else {
    return 'failed';
  }
}