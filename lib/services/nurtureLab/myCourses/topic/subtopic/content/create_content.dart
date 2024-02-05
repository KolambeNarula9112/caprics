import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

createContentByTab(context, subTopicId, tabId, type, priorityOrder, content) async{

  debugPrint('here 3 ${content.toString()}');



  // var jsonCreateBody = {
  //   "subTopicId": subTopicId,
  //   "tabId": tabId,
  //   "type": type,
  //   "content": content,
  //   "priorityOrder": priorityOrder,
  // };



  // APICalls apiCalls = APICalls(path: APIPath.createContent, body: jsonCreateBody);
  // dynamic response = await apiCalls.postData(withHeader: true);
  // debugPrint('response of create content: $response');
}