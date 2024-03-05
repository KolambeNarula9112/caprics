import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:provider/provider.dart';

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