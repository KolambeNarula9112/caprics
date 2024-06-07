import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/lessonPlanModel/content_model.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<CourseDetailsModel> getCourseDetails(String courseId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('categories: ${APIPath.courseDetails}$courseId');
  CourseDetailsModel courseDetails =
      CourseDetailsModel.fromJson(response['course']);

  int m, n;
  bool swapped;
  for(m =0; m< courseDetails.topics.length-1; m++) {
    swapped = false;
    for(n=0; n<courseDetails.topics.length-m-1; n++) {
      if (courseDetails.topics[n].topicOrder > courseDetails.topics[n+1].topicOrder) {
        var tempTopic = courseDetails.topics[n];
        courseDetails.topics[n] = courseDetails.topics[n+1];
        courseDetails.topics[n+1] = tempTopic;
        swapped = true;
      }
    }
    if(!swapped) {
      break;
    }
  }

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
  DashboardContentModel content = DashboardContentModel.fromJson(response['content']);
  return content;
}
