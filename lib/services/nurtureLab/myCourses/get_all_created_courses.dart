import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

getAllCreatedCourses() async {
  APICalls apiCalls = APICalls(path: APIPath.getCreatedCourses);
  dynamic response = await apiCalls.getData(withHeader: true);


}