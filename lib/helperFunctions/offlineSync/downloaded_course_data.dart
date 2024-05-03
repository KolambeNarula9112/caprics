import 'dart:convert';

import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadedCourseData(courseId, {gradeName, subjectName, subjectColorCode, courseCategory, topicDurationAliases}) async {

  List<DomainModel> allDomains = [];
  List<TaxanomyModel> allTaxanomy = [];
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

  String domain, taxanomy;


  await getDomains().then((data) async {
    if(sharedPreferences.get(Constants.domainKey) != null) {
      domain = sharedPreferences.get(Constants.domainKey) as String;
      allDomains = List.from(jsonDecode(domain)).map((e) => DomainModel.fromJson(e)).toList();
    }
    for(DomainModel item in data) {
      if(!allDomains.contains(item)) {
        item.fileName = await getFile(item.fileName);
        allDomains.add(item);
      }
    }
    // allDomains = data;
    debugPrint('domain ${allDomains.length}');
    // for(var domain in allDomains) {
    //   domain.fileName = await getFile(domain.fileName);
    // }
    sharedPreferences.setString(Constants.domainKey, jsonEncode(allDomains.map((e) => e.toJson()).toList()));
    debugPrint('domain ${allDomains.map((e) => e.toJson()).toList()}');
  });

  // APICalls domainApiCall = APICalls(path: APIPath.fetchDomains);
  // dynamic domainResponse = await domainApiCall.getData(withHeader: true);
  // debugPrint('domain $domainResponse');
  // for (int i = 0; i < domainResponse['domains'].length; i++) {
  //
  // }

  await getTaxanomies().then((data) async {
    if(sharedPreferences.get(Constants.taxanomyKey) != null) {
      taxanomy = sharedPreferences.get(Constants.taxanomyKey) as String;
      allTaxanomy = List.from(jsonDecode(taxanomy)).map((e) => TaxanomyModel.fromJson(e)).toList();
    }
    for(TaxanomyModel item in data) {
      if(!allTaxanomy.contains(item)) {
        item.fileName = await getFile(item.fileName);
        allTaxanomy.add(item);
      }
    }
    debugPrint('taxanomy ${allTaxanomy.length}');
    // for(var taxanomy in allTaxanomy) {
    //   taxanomy.fileName = await getFile(taxanomy.fileName);
    // }
    sharedPreferences.setString(Constants.taxanomyKey, jsonEncode(allTaxanomy.map((e) => e.toJson()).toList()));
    debugPrint('taxanomy ${allTaxanomy.map((e) => e.toJson()).toList()}');

  });


  APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);

  response = response['course'];
  // debugPrint('courseJson!@# $response');
  response['classId'] = gradeName;
  response['subjectId'] = subjectName;
  response['subjectColorCode'] = subjectColorCode;
  await getFile(courseCategory['iconPath']).then((value) {
    courseCategory['iconPath'] = value;
    response['courseCategoryId'] = courseCategory;
  });
  response['fileName'] = await getFile(response['fileName']);
  response['topicDurationAliases'] = topicDurationAliases;

  // for(var topic in response['topics']) {
  //   for(var subtopic in topic['subTopics']) {
  //     for(var tab in subtopic['tabs']) {
  //       for(var page in tab['page']) {
  //         if(page['type'] == 'domain') {
  //           for(var domain in allDomains) {
  //             if(domain.id == page['content']['domainId']) {
  //               page['content']['domainId'] = {
  //                 'iconPath': domain.fileName,
  //                 'name': domain.name
  //               };
  //               break;
  //             }
  //           }
  //         } else {
  //           if(page['content'].containsKey('taxonomyId')) {
  //             for(var tax in allTaxanomy) {
  //               if(tax.id == page['content']['taxonomyId']) {
  //                 page['content']['taxonomyId'] = {
  //                   'iconPath': tax.fileName,
  //                   'name': tax.name,
  //                   'colorCode': tax.colorCode
  //                 };
  //                 break;
  //               }
  //             }
  //           }
  //         }
  //       }
  //     }
  //   }
  // }

  // debugPrint('courseJson!@# ${response}');
  DownloadedCourse downloadedCourse = DownloadedCourse.fromJson(response);
  debugPrint('courseJson!@# $downloadedCourse}');
}

Future<String> getFile(url) async {
  String filePath = '';
  await FileDownloader.downloadFile(
      url: url.contains('s3')?
      url:
      Constants.capricsUploadsAPI + url,
      name: url,
      notificationType: NotificationType.disabled,
      downloadDestination: DownloadDestinations.appFiles,
      onProgress: (String? fileName, double progress) {
        debugPrint('FILE HAS PROGRESS $progress');
      },
      onDownloadCompleted: (String path) {
        debugPrint('FILE DOWNLOADED TO PATH: $path');
      },
      onDownloadError: (String error) {
        debugPrint('DOWNLOAD ERROR: $error');
      }
  ).then((value) {
    if(value != null) {
      filePath = value.path;
    }
  });
  // filePath.replaceAll(from, replace)

  return filePath;
}