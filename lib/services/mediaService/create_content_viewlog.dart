import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

createContentViewLog(context,contentId,startDateTime,endDate,lastPositionInSec) async {
  var jsonContentViewLog = {
    'contentId': contentId,
    'startDateTime': startDateTime,
    'endDate': endDate,
    'lastPositionInSec': lastPositionInSec,
  };

  APICalls apiCalls = APICalls(path: APIPath.createContentViewLog,  body: jsonContentViewLog);
  dynamic response = await apiCalls.postData(withHeader: true);
  //print(('createList@@ ${response}'));
  if(response["status"] == "success") {
    return response;

  } else {
    return 'failed';
  }
}