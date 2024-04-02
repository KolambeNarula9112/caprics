import 'package:caprics/models/courseModels/methodologies.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<MethodologyModel>> getMethodologies() async{
  List<MethodologyModel> methodologies = [];
  APICalls apiCalls = APICalls(path: APIPath.getMethodologies);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of methodologies: $response');
  if(response['status'] == 'success') {
    for(var methodology in response['methodologies']) {
      methodologies.add(MethodologyModel.fromJson(methodology));
    }
  }
  // debugPrint('result of get methodologies: $methodologies');
  return methodologies;
}