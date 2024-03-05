import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

createPlayList(context,playlistName,visibility) async {
  var createPlaylistJson = {
    'playlistName': playlistName,
    // 'contents': contents,
    'visibility': visibility,
  };

  APICalls apiCalls = APICalls(path: APIPath.createPlayList,  body: createPlaylistJson);
  dynamic response = await apiCalls.postData(withHeader: true);
  //print(('createList@@ ${response}'));
  if(response["status"] == "success") {
    return response;

  } else {
    return 'failed';
  }
}