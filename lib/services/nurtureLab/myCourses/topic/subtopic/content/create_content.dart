import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

createContentByTab(context, subTopicId, tabId, type, priorityOrder, content) async{
  var jsonCreateBody = {
    "subTopicId": subTopicId,
    "tabId": tabId,
    "type": type,
    "content": content,
    "priorityOrder": priorityOrder,
  };
  
  APICalls apiCalls = APICalls(path: APIPath.createContent, body: jsonCreateBody);
  dynamic response = await apiCalls.postData(withHeader: true);
}