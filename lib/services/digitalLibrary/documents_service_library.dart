import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future getDocuments() async {
  APICalls apiCalls = APICalls(path: APIPath.getDocument,body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('doucuments: ${response['content']}');
  if(response['status'] == 'success') {
    DashboardContentPaginationDataModel dashboardContentPaginationData = DashboardContentPaginationDataModel.fromJson(response['pagination']);
    // debugPrint('dashboardContentPaginationData ${dashboardContentPaginationData.toJson()}');
    List<DashboardContentModel> contents = List<DashboardContentModel>.from(response['content'].map((e) => DashboardContentModel.fromJson(e))).toList();
    contents.removeWhere((element) => (!(element.includeInDigitalLibrary ?? false) || !(element.accessibility?.contains('Instructors') ?? false)));
    // debugPrint('after response of get documents $contents');
    return [contents, dashboardContentPaginationData];
  } else {
    return 'failed';
  }
}