import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';

createContentByTab(context, subTopicId, tabId, type, priorityOrder, content, put, {contentId}) async{

  var jsonCreateBody = {
    "subTopicId": subTopicId,
    "tabId": tabId,
    "type": type,
    "content": content,
    "priorityOrder": priorityOrder,
  };
  if(contentId != null) {
    jsonCreateBody.addAll({
      "courseContentId": contentId
    });
  }

  debugPrint('here 3 $jsonCreateBody');

  APICalls apiCalls = APICalls(path: APIPath.createOrGetOrDeleteContent, body: jsonCreateBody);
  dynamic response;
  if(put) {
    response = await apiCalls.putData();
  } else {
    response = await apiCalls.postData(withHeader: true);
  }
  debugPrint('response of create content: $response');
  if(response["status"] != "success") {
    showSnackbar(context, response["message"]);
  }
}

getContentsByTab(context, tabId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.createOrGetOrDeleteContent}/$tabId', body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get tab content $response');
  if(response["status"] == "success") {
    return response["contents"];
  } else {
   return 'failed';
  }
}

Future<bool> deleteContentById(contentId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.createOrGetOrDeleteContent}/$contentId', body: {});
  dynamic response = await apiCalls.deleteData();
  debugPrint('response of delete content: $response');
  if(response['status'] == 'success'){
    return true;
  }
  return false;
}