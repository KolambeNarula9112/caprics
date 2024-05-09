import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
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
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

downloadCourseData(context, {courseId, gradeName, subjectName, subjectColorCode, courseCategory, topicDurationAliases, callbackFunc}) async {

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
    int courseStorage = 0
    , domainStorage = 0
    , taxanomyStorage = 0
    , skillsStorage = 0
    , methodologiesStorage = 0;

    await getDomains().then((data) async {
      int len =0;
      if(sharedPreferences.get(Constants.domainKey) != null) {
        String domain = sharedPreferences.get(Constants.domainKey) as String;
        allDomains = List.from(jsonDecode(domain)).map((e) => DomainModel.fromJson(e)).toList();
      }
      // debugPrint('domain 1 ${allDomains.length}');
      for(DomainModel item in data) {
        bool itemFound = false;
        for(var domain in allDomains) {
          if(domain.id == item.id) {
            try{
              len = await File(domain.fileName).length();
              domainStorage += len;
            } catch(e) {
              Exception(PathNotFoundException);
            }
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          try{
            len = await File(item.fileName).length();
            debugPrint('### storage domain 0: $domainStorage');
            domainStorage += len;
            debugPrint('### storage domain 1: $domainStorage');
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allDomains.add(item);
        }
      }
      sharedPreferences.setString(Constants.domainKey, jsonEncode(allDomains.map((e) => e.toJson()).toList()));
      domainStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.domainKey) ?? '')).length;
      debugPrint('### storage domain 2: $domainStorage');
    });

    await getTaxanomies().then((data) async {
      int len = 0;
      if(sharedPreferences.get(Constants.taxanomyKey) != null) {
        String taxanomy = sharedPreferences.get(Constants.taxanomyKey) as String;
        allTaxanomy = List.from(jsonDecode(taxanomy)).map((e) => TaxanomyModel.fromJson(e)).toList();
      }
      // debugPrint('taxanomy 1 ${allTaxanomy.length}');
      for(TaxanomyModel item in data) {
        bool itemFound = false;
        for(var taxanomy in allTaxanomy) {
          if(taxanomy.id == item.id) {
            try{
              len = await File(taxanomy.fileName).length();
              taxanomyStorage += len;
            } catch(e) {
              Exception(PathNotFoundException);
            }
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          try{
            len = await File(item.fileName).length();
            debugPrint('### storage taxanomy 0: $taxanomyStorage');
            taxanomyStorage += len;
            debugPrint('### storage taxanomy 1: $taxanomyStorage');
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allTaxanomy.add(item);
        }
      }
      sharedPreferences.setString(Constants.taxanomyKey, jsonEncode(allTaxanomy.map((e) => e.toJson()).toList()));
      taxanomyStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.taxanomyKey) ?? '')).length;
      debugPrint('### storage taxanomy 2: $taxanomyStorage');
      // debugPrint('taxanomy 2 ${allTaxanomy.map((e) => e.toJson()).toList()}');
    });

    await getSkills().then((value) async {
      int len = 0;
      if(sharedPreferences.get(Constants.skillsKey) != null) {
        String skills = sharedPreferences.get(Constants.skillsKey) as String;
        allSkills = List.from(jsonDecode(skills)).map((e) => SkillsModel.fromJson(e)).toList();
      }
      for(SkillsModel item in value) {
        bool itemFound = false;
        for(var skill in allSkills) {
          if(skill.id == item.id) {
            try{
              len = await File(skill.fileName ?? '').length();
              skillsStorage += len;
            } catch(e) {
              Exception(PathNotFoundException);
            }
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          try{
            len = await File(item.fileName ?? '').length();
            debugPrint('### storage skill 0: $skillsStorage');
            skillsStorage += len;
            debugPrint('### storage skill 1: $skillsStorage');
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allSkills.add(item);
        }
      }
      sharedPreferences.setString(Constants.skillsKey, jsonEncode(allSkills.map((e) => e.toJson()).toList()));
      skillsStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.skillsKey) ?? '')).length;
      debugPrint('### storage skill 2: $skillsStorage');
    });

    await getMethodologies().then((value) async {
      int len = 0;
      if(sharedPreferences.get(Constants.methodologiesKey) != null) {
        String methodologies = sharedPreferences.get(Constants.methodologiesKey) as String;
        allMethodologies = List.from(jsonDecode(methodologies)).map((e) => MethodologyModel.fromJson(e)).toList();
      }
      for(MethodologyModel item in value) {
        bool itemFound = false;
        for(var methodology in allMethodologies) {
          if(methodology.id == item.id) {
            try{
              len = await File(methodology.fileName).length();
              debugPrint('### storage methodology 0: $methodologiesStorage');
              methodologiesStorage += len;
              debugPrint('### storage methodology 1: $methodologiesStorage');
            } catch(e) {
              Exception(PathNotFoundException);
            }
            itemFound = true;
            break;
          }
        }
        if(!itemFound) {
          item.fileName = await getFile(item.fileName);
          try{
            len = await File(item.fileName).length();
            debugPrint('### storage methodology 0: $methodologiesStorage');
            methodologiesStorage += len;
            debugPrint('### storage methodology 1: $methodologiesStorage');
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allMethodologies.add(item);
        }
      }
      sharedPreferences.setString(Constants.methodologiesKey, jsonEncode(allMethodologies.map((e) => e.toJson()).toList()));
      methodologiesStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.methodologiesKey) ?? '')).length;
      debugPrint('### storage methodology 2: $methodologiesStorage');
    });


    APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}/$courseId');
    dynamic response = await apiCalls.getData(withHeader: true);

    response = response['course'];
    response['classId'] = gradeName;
    response['subjectId'] = subjectName;
    response['subjectColorCode'] = subjectColorCode;
    await getFile(courseCategory['iconPath']).then((value) async {
      courseCategory['iconPath'] = value;
      int len =0;
      try{
        len = await File(value).length();
        debugPrint('### storage category 0: $courseStorage');
        courseStorage += len;
        debugPrint('### storage category 1: $courseStorage');
      } catch (e) {
        Exception(PathNotFoundException);
      }
      response['courseCategoryId'] = courseCategory;
    });

    await getFile(response['fileName']).then((value) async {
      response['fileName'] = value;
      int len =0;
      try{
        len = await File(value).length();
        debugPrint('### storage thumbnail 0: $courseStorage');
        courseStorage += len;
        debugPrint('### storage thumbnail 1: $courseStorage');
      } catch (e) {
        Exception(PathNotFoundException);
      }
    });

    response['topicDurationAliases'] = topicDurationAliases;

    for(var topic in response['topics']) {
      for(var subtopic in topic['subTopics']) {
        for(var tab in subtopic['tabs']) {
          for(var page in tab['page']) {
            switch(page['type']){
              case 'image':
                if(page['content'] != null) {
                  await getFile(page['content']['image']).then((value) async {
                    page['content']['image'] = value;
                    int len = 0;
                    try {
                      len = await File(value).length();
                      courseStorage += len;
                    } catch (e) {
                      Exception(PathNotFoundException);
                    }
                  });
                }
                break;
              case 'images':
                if(page['content'] != null) {
                  for(int i=0; i<page['content']['image'].length; i++) {
                    await getFile(page['content']['image'][i]).then((value) async {
                      page['content']['image'][i] = value;
                      int len = 0;
                      try {
                        len = await File(value).length();
                        courseStorage += len;
                      } catch (e) {
                        Exception(PathNotFoundException);
                      }
                    });
                  }
                }
            }

          }
        }
      }
    }

    DownloadedCourse downloadedCourse = DownloadedCourse.fromJson(response);
    debugPrint('### storage course 0: $courseStorage');
    courseStorage += Uint8List.fromList(utf8.encode(jsonEncode(downloadedCourse.toJson()))).length;
    debugPrint('### storage course 1: $courseStorage');
    downloadedCourses.add(downloadedCourse);
    debugPrint('!@# $downloadedCourses');
    Constants.totalStorage = courseStorage + Constants.previousCoursesStorage + domainStorage + taxanomyStorage + skillsStorage
                              + methodologiesStorage ;
    Constants.previousCoursesStorage += courseStorage;
    // debugPrint('!@# 1');
    Provider.of<DownloadedCoursesProvider>(context, listen: false).getDownloadedCourses();
    // debugPrint('!@# 2');
    sharedPreferences.setString(Constants.downloadedCoursesKey, jsonEncode(downloadedCourses));
    // debugPrint('!@# 3');
    sharedPreferences.setInt(Constants.totalStorageKey, Constants.totalStorage);
    sharedPreferences.setInt(Constants.previousCoursesStorageKey , Constants.previousCoursesStorage);
    // debugPrint('!@# 4');
    callbackFunc();
  } else {
    debugPrint('else!@# already downloaded');
    callbackFunc();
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