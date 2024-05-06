import 'dart:convert';
import 'package:caprics/models/courseModels/methodologies.dart';
import 'package:caprics/models/courseModels/skills.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_methodologies.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_skills.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadCourseData(courseId, {gradeName, subjectName, subjectColorCode, courseCategory, topicDurationAliases}) async {

  List<DomainModel> allDomains = [];
  List<TaxanomyModel> allTaxanomy = [];
  List<SkillsModel> allSkills = [];
  List<MethodologyModel> allMethodologies = [];
  List<DownloadedCourse> downloadedCourses = [];
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  if(sharedPreferences.get(Constants.downloadedCoursesKey) != null) {
    downloadedCourses = List.from(jsonDecode(sharedPreferences.getString(Constants.downloadedCoursesKey)!)).map((e) => DownloadedCourse.fromJson(e)).toList();
  }

  bool found = false;

  for(var item in downloadedCourses) {
    if(item.id == courseId) {
      found = true; break;
    }
  }

  if(!found) {
    await getDomains().then((data) async {
      if(sharedPreferences.get(Constants.domainKey) != null) {
        String domain = sharedPreferences.get(Constants.domainKey) as String;
        allDomains = List.from(jsonDecode(domain)).map((e) => DomainModel.fromJson(e)).toList();
      }
      debugPrint('domain 1 ${allDomains.length}');
      for(DomainModel item in data) {
        bool itemFound = false;
        for(var domain in allDomains) {
          if(domain.id == item.id) {
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          allDomains.add(item);
        }
      }
      sharedPreferences.setString(Constants.domainKey, jsonEncode(allDomains.map((e) => e.toJson()).toList()));
      debugPrint('domain 2 ${allDomains.map((e) => e.toJson()).toList()}');
    });

    await getTaxanomies().then((data) async {
      if(sharedPreferences.get(Constants.taxanomyKey) != null) {
        String taxanomy = sharedPreferences.get(Constants.taxanomyKey) as String;
        allTaxanomy = List.from(jsonDecode(taxanomy)).map((e) => TaxanomyModel.fromJson(e)).toList();
      }
      debugPrint('taxanomy 1 ${allTaxanomy.length}');
      for(TaxanomyModel item in data) {
        bool itemFound = false;
        for(var taxanomy in allTaxanomy) {
          if(taxanomy.id == item.id) {
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          allTaxanomy.add(item);
        }
      }
      sharedPreferences.setString(Constants.taxanomyKey, jsonEncode(allTaxanomy.map((e) => e.toJson()).toList()));
      debugPrint('taxanomy 2 ${allTaxanomy.map((e) => e.toJson()).toList()}');
    });

    await getSkills().then((value) async {
      if(sharedPreferences.get(Constants.skillsKey) != null) {
        String skills = sharedPreferences.get(Constants.skillsKey) as String;
        allSkills = List.from(jsonDecode(skills)).map((e) => SkillsModel.fromJson(e)).toList();
      }
      for(SkillsModel item in value) {
        bool itemFound = false;
        for(var skill in allSkills) {
          if(skill.id == item.id) {
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          allSkills.add(item);
        }
      }
      sharedPreferences.setString(Constants.skillsKey, jsonEncode(allSkills.map((e) => e.toJson()).toList()));
    });

    await getMethodologies().then((value) async {
      if(sharedPreferences.get(Constants.methodologiesKey) != null) {
        String methodologies = sharedPreferences.get(Constants.methodologiesKey) as String;
        allMethodologies = List.from(jsonDecode(methodologies)).map((e) => MethodologyModel.fromJson(e)).toList();
      }
      for(MethodologyModel item in value) {
        bool itemFound = false;
        for(var methodology in allMethodologies) {
          if(methodology.id == item.id) {
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          allMethodologies.add(item);
        }
      }
      sharedPreferences.setString(Constants.methodologiesKey, jsonEncode(allMethodologies.map((e) => e.toJson()).toList()));
    });


    APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}/$courseId');
    dynamic response = await apiCalls.getData(withHeader: true);

    response = response['course'];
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
    // debugPrint('!@# $response');
    DownloadedCourse downloadedCourse = DownloadedCourse.fromJson(response);
    downloadedCourses.add(downloadedCourse);
    debugPrint('!@# $downloadedCourses');
    sharedPreferences.setString(Constants.downloadedCoursesKey, jsonEncode(downloadedCourses));

    // debugPrint('courseJson!@# $downloadedCourse}');
  } else {
    debugPrint('else!@# already downloaded}');
  }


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