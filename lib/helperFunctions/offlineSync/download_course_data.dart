import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:caprics/models/courseModels/methodologies.dart';
import 'package:caprics/models/courseModels/skills.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_methodologies.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_skills.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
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
    Constants.downloadingCourse = true;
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
      for(DomainModel item in data) {
        bool itemFound = false;
        for(var domain in allDomains) {
          if(domain.id == item.id) {
            try{
              len = await File(domain.fileName.replaceAll('%20', ' ')).length();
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
            len = await File(item.fileName.replaceAll('%20', ' ')).length();
            domainStorage += len;
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allDomains.add(item);
        }
      }
      sharedPreferences.setString(Constants.domainKey, jsonEncode(allDomains.map((e) => e.toJson()).toList()));
      domainStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.domainKey) ?? '')).length;
    });

    await getTaxanomies().then((data) async {
      int len = 0;
      if(sharedPreferences.get(Constants.taxanomyKey) != null) {
        String taxanomy = sharedPreferences.get(Constants.taxanomyKey) as String;
        allTaxanomy = List.from(jsonDecode(taxanomy)).map((e) => TaxanomyModel.fromJson(e)).toList();
      }
      for(TaxanomyModel item in data) {
        bool itemFound = false;
        for(var taxanomy in allTaxanomy) {
          if(taxanomy.id == item.id) {
            try{
              len = await File(taxanomy.fileName.replaceAll('%20', ' ')).length();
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
            len = await File(item.fileName.replaceAll('%20', ' ')).length();
            taxanomyStorage += len;
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allTaxanomy.add(item);
        }
      }
      sharedPreferences.setString(Constants.taxanomyKey, jsonEncode(allTaxanomy.map((e) => e.toJson()).toList()));
      taxanomyStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.taxanomyKey) ?? '')).length;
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
              len = await File((skill.fileName ?? '').replaceAll('%20', ' ')).length();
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
            len = await File((item.fileName ?? '').replaceAll('%20', ' ')).length();
            skillsStorage += len;} catch (e) {
            Exception(PathNotFoundException);
          }
          allSkills.add(item);
        }
      }
      sharedPreferences.setString(Constants.skillsKey, jsonEncode(allSkills.map((e) => e.toJson()).toList()));
      skillsStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.skillsKey) ?? '')).length;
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
              len = await File(methodology.fileName.replaceAll('%20', ' ')).length();
              methodologiesStorage += len;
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
            len = await File(item.fileName.replaceAll('%20', ' ')).length();
            methodologiesStorage += len;
          } catch (e) {
            Exception(PathNotFoundException);
          }
          allMethodologies.add(item);
        }
      }
      sharedPreferences.setString(Constants.methodologiesKey, jsonEncode(allMethodologies.map((e) => e.toJson()).toList()));
      methodologiesStorage += Uint8List.fromList(utf8.encode(sharedPreferences.getString(Constants.methodologiesKey) ?? '')).length;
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
        len = await File(value.replaceAll('%20', ' ')).length();
        courseStorage += len;
      } catch (e) {
        Exception(PathNotFoundException);
      }
      response['courseCategoryId'] = courseCategory;
    });

    await getFile(response['fileName']).then((value) async {
      response['fileName'] = value;
      int len =0;
      try{
        len = await File(value.replaceAll('%20', ' ')).length();
        courseStorage += len;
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
                      len = await File(value.replaceAll('%20', ' ')).length();
                      courseStorage += len;
                    } catch (e) {
                      Exception(PathNotFoundException);
                    }
                  });
                }
                else if(page['contentId'].toString().isNotEmpty) {
                  DashboardContentModel con = await getContent(page['contentId']);
                  await getFile(con.thumbnail?.fileName).then((value) async {
                    page['contentId'] = value;
                    int len = 0;
                    try {
                      len = await File(value.replaceAll('%20', ' ')).length();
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
                        len = await File(value.replaceAll('%20', ' ')).length();
                        courseStorage += len;
                      } catch (e) {
                        Exception(PathNotFoundException);
                      }
                    });
                  }
                }
                break;

              case 'video':
                if(page['contentId'] == null) {
                  if(page['content']['file'].contains('s3')) {
                    await getFile(page['content']['file']).then((value) async {
                      page['content']['file'] = value;
                      try {
                        courseStorage += await File(value.replaceAll('%20', ' ')).length();
                      } catch (e) {
                        Exception(PathNotFoundException);
                      }
                    });
                  } else {
                    page['content']['file'] = 'false';
                  }
                }
                else {
                  DashboardContentModel con = await getContent(page['contentId']);
                  if((con.contentUrl ?? '').contains('s3')) {
                    await getFile((con.contentUrl ?? '')).then((value) async {
                      page['contentId'] = value;
                      try {
                        courseStorage += await File(value.replaceAll('%20', ' ')).length();
                      } catch (e) {
                        Exception(PathNotFoundException);
                      }
                    });
                  }
                  else {
                    page['contentId'] = 'false';
                  }
                }
                break;
              case 'file':
                if(page['content']['file'] != null) {
                  await getFile(page['content']['file']).then((value) async {
                    page['content']['file'] = value;
                    int len = 0;
                    try {
                      len = await File(value.replaceAll('%20', ' ')).length();
                      courseStorage += len;
                    } catch (e) {
                      Exception(PathNotFoundException);
                    }
                  });
                }
                else {
                  page['content']['file'] = 'false';
                }

                break;
              case 'document':
                if(page['contentId'] == null) {
                  if(page['content']['file'] != null) {
                    await getFile(page['content']['file']).then((value) async {
                      page['content']['file'] = value;
                      try {
                        courseStorage += await File(value.replaceAll('%20', ' ')).length();
                      } catch (e) {
                        Exception(PathNotFoundException);
                      }
                    });
                  }
                  else {
                    page['content']['file'] = 'false';
                  }
                } else {
                  DashboardContentModel con = await getContent(page['contentId']);
                  if((con.contentUrl ?? '').isNotEmpty) {
                    await getFile((con.contentUrl ?? '')).then((value) async {
                      page['contentId'] = value;
                      try {
                        courseStorage += await File(value.replaceAll('%20', ' ')).length();
                      } catch (e) {
                        Exception(PathNotFoundException);
                      }
                    });
                  }
                  else {
                    page['contentId'] = 'false';
                  }
                }
                break;
            }

          }
        }
      }
    }

    DownloadedCourse downloadedCourse = DownloadedCourse.fromJson(response);
    courseStorage += Uint8List.fromList(utf8.encode(jsonEncode(downloadedCourse.toJson()))).length;
    downloadedCourses.add(downloadedCourse);

    Constants.totalStorage = courseStorage + Constants.previousCoursesStorage + domainStorage + taxanomyStorage + skillsStorage
                              + methodologiesStorage ;
    Constants.previousCoursesStorage += courseStorage;
    sharedPreferences.setString(Constants.downloadedCoursesKey, jsonEncode(downloadedCourses));
    sharedPreferences.setInt(Constants.totalStorageKey, Constants.totalStorage);
    sharedPreferences.setInt(Constants.previousCoursesStorageKey , Constants.previousCoursesStorage);
    Constants.downloadingCourse = false;
  }
  return false;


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

  return filePath.replaceAll('%20', ' ');
}