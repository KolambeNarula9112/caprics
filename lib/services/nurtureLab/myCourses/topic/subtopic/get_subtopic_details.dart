import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<dynamic> getSubtopicDetails(subtopicId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getSubtopicDetails}/$subtopicId');
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response["status"] == "success") {
    return response;
  } else {
    return 'error';
  }
}