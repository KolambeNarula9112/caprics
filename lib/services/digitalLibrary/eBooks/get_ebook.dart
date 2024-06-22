import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

getAssignedEbooks() async {
  APICalls apiCalls = APICalls(path: '${APIPath.getAssignedEbook}/${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get assigned ebooks: $response');
  
}