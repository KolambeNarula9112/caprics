import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List> getBoards() async{
  List boards = [];
  APICalls apiCalls = APICalls(path: APIPath.getBoards);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of boards: $response');
  if(response['status'] == 'success') {
    for(var subject in response['boards']) {
      boards.add([subject['name'], subject['_id']]);
    }
  }
  // debugPrint('result of get boards: $boards');
  return boards;
}