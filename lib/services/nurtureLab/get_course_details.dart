import 'package:caprics/models/lessonPlanModel/content_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<CourseDetailsModel> getCourseDetails(String courseId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('categories: ${APIPath.courseDetails}$courseId');
  CourseDetailsModel courseDetails =
      CourseDetailsModel.fromJson(response['course']);
  return courseDetails;
}

getDomains() async {
  APICalls apiCalls = APICalls(path: APIPath.fetchDomains);
  dynamic response = await apiCalls.getData(withHeader: true);
  List<DomainModel> domains = [];
  for (int i = 0; i < response['domains'].length; i++) {
    domains.add(DomainModel.fromJson(response['domains'][i]));
  }
  return domains;
}

getTaxanomies() async {
  APICalls apiCalls = APICalls(path: APIPath.fetchTaxanomies);
  dynamic response = await apiCalls.getData(withHeader: true);
  List<TaxanomyModel> taxonomies = [];
  for (int i = 0; i < response['taxonomies'].length; i++) {
    taxonomies.add(TaxanomyModel.fromJson(response['taxonomies'][i]));
  }
  return taxonomies;
}

getContent(String contentId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getContent}/$contentId');
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('content: ${APIPath.getContent}/$contentId');
  ContentIdModel content = ContentIdModel.fromJson(response['content']);
  return content;
}
