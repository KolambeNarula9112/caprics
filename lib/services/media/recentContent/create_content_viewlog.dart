import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/media/recent_viewed_content_provider.dart';
import 'package:provider/provider.dart';

createContentViewLog(context, contentId, endDate/*,startDateTime,lastPositionInSec*/) async {
  var jsonContentViewLog = {
    'contentId': contentId,
    'endDate': endDate.toString()
    // 'startDateTime': startDateTime,
    // 'lastPositionInSec': lastPositionInSec,
  };

  APICalls apiCalls = APICalls(path: APIPath.createContentViewLog,  body: jsonContentViewLog);
  dynamic response = await apiCalls.postData(withHeader: true);
  //print(('createList@@ ${response}'));
  if(response["status"] == "success") {
    Provider.of<RecentViewedContentProvider>(context, listen: false).getRecentViewedContent();
    return response;
  } else {
    return 'failed';
  }
}