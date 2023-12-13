import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

getCourseDetailsList(courseList) async {
  final List<CourseDetailsModel> courseDetailsList = [];
  for(int i=0; i<courseList.length; i++){
    APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}${courseList[i].id}');
    dynamic response = await apiCalls.getData(withHeader: true);
    CourseDetailsModel courseDetails =
    CourseDetailsModel.fromJson(response['course']);
    courseDetailsList.add(courseDetails);
  }
  return courseDetailsList;
}