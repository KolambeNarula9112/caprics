import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List> getVersions() async{
  List version = [];
  APICalls apiCalls = APICalls(path: APIPath.getVersion);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of version: $response');
  if(response['status'] == 'success') {
    for(var subject in response['versions']) {
      version.add([subject['name'], subject['_id']]);
    }
  }
  // debugPrint('result of get version: $version');
  return version;
}