import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

getAllCreatedCourses() async {
  APICalls apiCalls = APICalls(path: APIPath.getCreatedCourses);
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response['status'] == 'success') {
    List<NewCourseModel> createdCourses = List.from(response['courses'])
        .map((e) => NewCourseModel.fromJson(e))
        .toList();
    return createdCourses;
  } else {
    return 'failed';
  }
}