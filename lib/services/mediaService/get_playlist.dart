import 'package:caprics/models/mediaModels/add_playlist_content_models.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<PlayListModels> getPlayList() async {
  APICalls apiCalls = APICalls(path: APIPath.getPlayList,body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  PlayListModels playListModels = PlayListModels.fromJson(response);
  return playListModels;
}


Future<AddPlayListContentModels> getAddPlayListContents() async{
  APICalls apiCalls = APICalls(path: APIPath.getAddPlayListContents, body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  AddPlayListContentModels addPlayListContentModels = AddPlayListContentModels.fromJson(response);
  return addPlayListContentModels;
}
