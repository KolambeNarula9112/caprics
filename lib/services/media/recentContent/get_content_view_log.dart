import 'package:caprics/models/mediaModels/recent_viewed_content__models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<RecentViewedContentModel>> getRecentViewedContentLog() async {
  List<RecentViewedContentModel> viewLog = [];
  APICalls apiCalls = APICalls(path: APIPath.recentViewedContent, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  debugPrint('response@@@@@@@@@@@@@@@@@@@@ $response ${DateTime.now()}');
  if(response['status'] == 'success') {
     viewLog = List<RecentViewedContentModel>.from(response['data'].map((e) => RecentViewedContentModel.fromJson(e))).toList();
  }
  return viewLog;
}