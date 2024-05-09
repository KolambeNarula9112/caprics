import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

deleteCourseData(context, DownloadedCourse course) async {
  Constants.totalStorage -= Uint8List.fromList(utf8.encode(jsonEncode(course.toJson()))).length;
  Constants.previousCoursesStorage -= Uint8List.fromList(utf8.encode(jsonEncode(course.toJson()))).length;
  if(course.thumbnailPath != null) {
    int len =0;
    try{
      len = await File(course.thumbnailPath!.replaceAll('%20', ' ')).length();
      Constants.totalStorage -= len;
      Constants.previousCoursesStorage -= len;
    } catch (e) {
      Exception(PathNotFoundException);
    }
    await File(course.thumbnailPath!.replaceAll('%20', ' ')).delete();
  }
  if(course.courseCategory?.iconPath != null) {
    int len =0;
    try{
      len = await File(course.courseCategory!.iconPath!.replaceAll('%20', ' ')).length();
      Constants.totalStorage -= len;
      Constants.previousCoursesStorage -= len;
    } catch (e) {
      Exception(PathNotFoundException);
    }
    await File(course.courseCategory!.iconPath!.replaceAll('%20', ' ')).delete();
  }
  for(var topic in course.topics) {
    for(var subtopic in topic.subtopics) {
      for(var tab in subtopic.tabs) {
        for(var page in tab.pages) {
          switch(page.type) {
            case 'image':
              if(page.content?.image != null) {
                int len =0;
                try{
                  len = await File(page.content!.image!.replaceAll('%20', ' ')).length();
                  Constants.totalStorage -= len;
                  Constants.previousCoursesStorage -= len;
                } catch (e) {
                  Exception(PathNotFoundException);
                }
                await File(page.content!.image!.replaceAll('%20', ' ')).delete();
              }
              break;
            case 'images':
              if((page.content?.images ?? []).isNotEmpty) {
                for(int i=0; i< page.content!.images.length; i++) {
                  int len =0;
                  try{
                    len = await File(page.content!.images[i]!.replaceAll('%20', ' ')).length();
                    Constants.totalStorage -= len;
                    Constants.previousCoursesStorage -= len;
                  } catch (e) {
                    Exception(PathNotFoundException);
                  }
                  await File(page.content!.images[i].replaceAll('%20', ' ')).delete();
                }
              }
              break;
          }
        }
      }
    }
  }
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  var courses = sharedPreferences.get(Constants.downloadedCoursesKey);
  sharedPreferences.setInt(Constants.totalStorageKey, Constants.totalStorage);
  sharedPreferences.setInt(Constants.previousCoursesStorageKey, Constants.previousCoursesStorage);
  List<DownloadedCourse> downloadedCourses = List.from(jsonDecode(courses as String)).map((e) => DownloadedCourse.fromJson(e)).toList();
  downloadedCourses.removeWhere((element) => element.id == course.id);
  sharedPreferences.setString(Constants.downloadedCoursesKey, jsonEncode(downloadedCourses));
  Provider.of<DownloadedCoursesProvider>(context, listen: false).getDownloadedCourses();
  debugPrint('### after delete: ${downloadedCourses.length}');
}