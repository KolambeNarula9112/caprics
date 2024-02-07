import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

createOrUpdateTab(context, id, tabName, {isUpdate = false}) async{
  var jsonCreateTabBody = {
    'subTopicId':id,
    'name':tabName
  };
  var jsonUpdateTabBody = {
    'tabId':id,
    'name':tabName
  };
  APICalls apiCalls = APICalls(path: APIPath.createTabForSubtopic, body: isUpdate? jsonUpdateTabBody: jsonCreateTabBody);
  dynamic response;
  if(isUpdate) {
    response = await apiCalls.putData(withHeader: true);
  } else{
    response = await apiCalls.postData(withHeader: true);
  }
  if(response["status"]== "success") {
    return response;
  } else {
    return 'failed';
  }
}

getTabs(context, subtopicId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getTabBySubtopicId}/$subtopicId');
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response["status"]== "success") {
    return response;
  } else {
    return 'failed';
  }
}


deleteTab(context, tabId) async{
  // debugPrint('in delete: $tabId');
  APICalls apiCalls = APICalls(path: '${APIPath.deleteTab}/$tabId', body: {});
  dynamic response = await apiCalls.deleteData(withHeader: true);
  // debugPrint('response of delete tab: $response');
  if(response["status"]== "success") {
    // debugPrint('in success');
    return response;
  } else {
    // debugPrint('in failed');
    return 'failed';
  }
}