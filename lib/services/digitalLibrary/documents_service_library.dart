import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getDocuments({String gradeId = '', int page = 1}) async {
  String path = APIPath.getDocument;
  if(gradeId.isNotEmpty) {
    path += '&classId=$gradeId&page=$page&limit=50';
  }
  APICalls apiCalls = APICalls(path: path, body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('documents: ${response['content']}');
  if(response['status'] == 'success') {
    DashboardContentPaginationDataModel dashboardContentPaginationData = DashboardContentPaginationDataModel.fromJson(response['pagination']);
    // debugPrint('dashboardContentPaginationData ${dashboardContentPaginationData.toJson()}');
    List<DashboardContentModel> contents = List<DashboardContentModel>.from(response['content'].map((e) => DashboardContentModel.fromJson(e))).toList();
    // contents.removeWhere((element) => (!(element.includeInDigitalLibrary ?? false) || !(element.accessibility?.contains('Instructors') ?? false)));
    debugPrint('after response of get documents $contents');
    return [contents, dashboardContentPaginationData];
  } else {
    return 'failed';
  }
}