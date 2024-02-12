import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

reorderContentPriorityOrder(context, orderBody) async{
  APICalls apiCalls = APICalls(path: APIPath.reorderContentPriority, body: orderBody);
  dynamic response = await apiCalls.putData();
  debugPrint('response of reorder content: $response');
}