import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<List<String>> getRecentCourses() async {
  List<String> courseIds = [];
  APICalls apiCalls = APICalls(path: APIPath.getRecentCourses);
  dynamic response = await apiCalls.getData(withHeader: true,);
  // debugPrint('response of get recent courses: $response');
  for(int i=0; i<response['courses'].length; i++) {
    courseIds.add(response['courses'][i]['_id']);
  }
  // debugPrint('response of recent courses: $courseIds');
  return courseIds;
}