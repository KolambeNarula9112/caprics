import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<String> updateAddPlaylist(context, contentId, playlistId) async {
  var jsonBody = {
    "addContentId": contentId
  };
  APICalls apiCalls = APICalls(path: '${APIPath.updatePlayList}/$playlistId', body: jsonBody);
  dynamic response = await apiCalls.putData();
  if(response['status'] == 'success') {
    return 'success';
  }
  return 'failed';
}