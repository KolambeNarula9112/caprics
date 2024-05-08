import 'dart:convert';
import 'dart:io';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

deleteCourseData(context, DownloadedCourse course) async {
  if(course.thumbnailPath != null) {
    await File(course.thumbnailPath!.replaceAll('%20', ' ')).delete();
  }
  if(course.courseCategory?.iconPath != null) {
    await File(course.courseCategory!.iconPath!.replaceAll('%20', ' ')).delete();
  }
  for(var topic in course.topics) {
    for(var subtopic in topic.subtopics) {
      for(var tab in subtopic.tabs) {
        for(var page in tab.pages) {
          switch(page.type) {
            case 'image':
              if(page.content?.image != null) {
                await File(page.content!.image!.replaceAll('%20', ' ')).delete();
              }
              break;
            case 'images':
              if((page.content?.images ?? []).isNotEmpty) {
                for(int i=0; i< page.content!.images.length; i++) {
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
  List<DownloadedCourse> downloadedCourses = List.from(jsonDecode(courses as String)).map((e) => DownloadedCourse.fromJson(e)).toList();
  downloadedCourses.removeWhere((element) => element.id == course.id);
  sharedPreferences.setString(Constants.downloadedCoursesKey, jsonEncode(downloadedCourses));
  Provider.of<DownloadedCoursesProvider>(context, listen: false).getDownloadedCourses();
  debugPrint('### after delete: ${downloadedCourses.length}');
}