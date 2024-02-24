import 'package:caprics/models/mediaModels/content_view_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<ContentViewLogModels> getContentViewLog() async {
  APICalls apiCalls = APICalls(path: APIPath.getContentViewLog, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  //print('response@${response}');
  ContentViewLogModels contentViewLogModels = ContentViewLogModels.fromJson(response);
  return contentViewLogModels;
}