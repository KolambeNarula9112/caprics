import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getDocuments() async {
  APICalls apiCalls = APICalls(path: APIPath.getDocument,body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('doucuments: ${response['content']}');
  if(response['status'] == 'success') {
    List<DashboardContentModel> contents = List<DashboardContentModel>.from(response['content'].map((e) => DashboardContentModel.fromJson(e))).toList();
    return contents;
  } else {
    return 'failed';
  }
}