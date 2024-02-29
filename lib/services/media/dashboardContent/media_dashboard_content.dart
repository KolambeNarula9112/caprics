import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getMediaDashboardContent() async {
  APICalls apiCalls = APICalls(path: APIPath.getMediaDashboardContent);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get api: $response');
  return response;
}