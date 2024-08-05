import 'dart:ui';
import 'package:caprics/models/flashcard_and_ebook_category_model.dart';
import 'package:caprics/colors/colors.dart';
import 'package:flutter/cupertino.dart';

// class FlashcardCategoryModel{
//   final String id;
//   final BoardModel boardId;
//   final ClassModel classId;
//   final SubjectModel subjectId;
//   final String name;
//   final Color color1;
//   final Color color2;
//   final String addedBy;
//   final String updatedBy;
//   final DateTime updatedAt;
//   final DateTime createdAt;
//
//
//   FlashcardCategoryModel({
//     required this.id,
//     required this.boardId,
//     required this.classId,
//     required this.subjectId,
//     required this.name,
//     required this.color1,
//     required this.color2,
//     required this.addedBy,
//     required this.updatedBy,
//     required this.updatedAt,
//     required this.createdAt,
//   });
//
//   factory FlashcardCategoryModel.fromJSON(Map<String,dynamic> json){
//     return FlashcardCategoryModel(
//       id: json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
//       boardId: json.containsKey('boardId') && json['boardId'] != null
//           ? BoardModel.fromJSON(json['boardId'])
//           : BoardModel.fromJSON({}) ,
//       classId: json.containsKey('classId') && json['classId'] != null
//           ? ClassModel.fromJSON(json['classId'])
//           : ClassModel.fromJSON({}),
//       subjectId: json.containsKey('subjectId') && json['subjectId'] != null
//           ? SubjectModel.fromJSON(json['subjectId'])
//           : SubjectModel.fromJSON({}),
//       name: json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
//       color1: json.containsKey('color1') && json['color1'] != null ? getColor(json['color1']) : category1Light,
//       color2: json.containsKey('color2') && json['color2'] != null ? getColor(json['color2']) : category1Light,
//       addedBy: json.containsKey('addedBy') && json['addedBy'] != null ? json['addedBy'] : 'NA',
//       updatedBy: json.containsKey('updatedBy') && json['updatedBy'] != null ? json['updatedBy'] : 'NA',
//       createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
//       updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
//     );
//   }
// }

class BoardModel{
  final String id;
  final String name;
  final String status;
  final DateTime createdAt;
  final String createdByName;
  final String createdBy;

  BoardModel({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.createdByName,
    required this.createdBy,
  });

  factory BoardModel.fromJSON(Map<String,dynamic> json){
    return BoardModel(
      id: json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      name: json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
      status: json.containsKey('status') && json['status'] != null ? json['status'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      createdBy: json.containsKey('createdByName') && json['createdByName'] != null ? json['createdByName'] : 'NA',
      createdByName: json.containsKey('createdBy') && json['createdBy'] != null ? json['createdBy'] : 'NA',
    );
  }
}

class ClassModel{
  final String id;
  final String boardId;
  final String status;
  final String name;
  final String createdByName;
  final DateTime createdAt;
  final String createdBy;
  final Color color;

  ClassModel({
    required this.id,
    required this.boardId,
    required this.status,
    required this.name,
    required this.createdByName,
    required this.createdAt,
    required this.createdBy,
    required this.color,
  });

  factory ClassModel.fromJSON(Map<String,dynamic> json){
    return ClassModel(
      id : json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      boardId : json.containsKey('boardId') && json['boardId'] != null ? json['boardId'] : 'NA',
      status : json.containsKey('status') && json['status'] != null ? json['status'] : 'NA',
      name : json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
      createdByName : json.containsKey('createdByName') && json['createdByName'] != null ? json['createdByName'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      createdBy : json.containsKey('createdBy') && json['createdBy'] != null ? json['createdBy'] : 'NA',
      color : json.containsKey('colorCode') && json['colorCode'] != null ? getColor(json['colorCode']) : category1Light,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['status'] = status;
    data['name'] = name;
    data['createdByName'] = createdAt.toString();
    data['createdAt'] = createdAt.toString();
    data['createdBy'] = createdBy.toString();
    // json['colorCode'] =
    return data;
  }
}

class SubjectModel{
  final String id;
  final String classId;
  final String name;
  final String subjectCode;
  final Color color;
  final String status;
  final DateTime createdAt;
  final String createdByName;
  final String createdBy;
  final String courseCategoryId;

  SubjectModel({
    required this.id,
    required this.classId,
    required this.name,
    required this.subjectCode,
    required this.color,
    required this.status,
    required this.createdAt,
    required this.createdByName,
    required this.createdBy,
    required this.courseCategoryId,
  });

  factory SubjectModel.fromJSON(Map<String,dynamic> json){
    return SubjectModel(
      id : json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      classId : json.containsKey('classId') && json['classId'] != null ? json['classId'] : 'NA',
      name : json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
      subjectCode : json.containsKey('subjectCode') && json['subjectCode'] != null ? json['subjectCode'] : 'NA',
      color : json.containsKey('colorCode') && json['colorCode'] != null ? getColor(json['colorCode']) : category1Light,
      status : json.containsKey('status') && json['status'] != null ? json['status'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      createdByName : json.containsKey('createdByName') && json['createdByName'] != null ? json['createdByName'] : 'NA',
      createdBy : json.containsKey('createdBy') && json['createdBy'] != null ? json['createdBy'] : 'NA',
      courseCategoryId : json.containsKey('courseCategoryId') && json['courseCategoryId'] != null ? json['courseCategoryId'] : 'NA',
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['classId'] = classId;
    data['name'] = name;
    data['subjectCode'] = subjectCode;
    // data['colorCode'] =
    data['status'] = status;
    data['createdAt'] = createdAt.toString();
    data['createdByName'] = createdByName.toString();
    data['createdBy'] = createdBy.toString();
    data['courseCategoryId'] = courseCategoryId;
    return data;
  }
}

class FlashcardSetModel{
  final String id;
  // final BoardModel boardId;
  final String boardId;
  final ClassModel classId;
  final SubjectModel subjectId;
  final FlashcardAndEbookCategoryModel categoryId;
  final String title;
  String thumbnail;
  final String description;
  final String theme;
  final List<String> tags;
  final List<String> accessibility;
  final bool isPaid;
  final bool isPortrait;
  final List<FlashcardModel> flashcards;
  final DateTime createdAt;
  final DateTime updatedAt;

  FlashcardSetModel({
    required this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.categoryId,
    required this.title,
    required this.thumbnail,
    required this.description,
    required this.theme,
    required this.tags,
    required this.accessibility,
    required this.isPaid,
    required this.isPortrait,
    required this.flashcards,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FlashcardSetModel.fromJSON(Map<String,dynamic> json){
    return FlashcardSetModel(
      id: json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      boardId: json.containsKey('boardId') && json['boardId'] != null ? json['boardId'] : 'NA',
      // boardId: json.containsKey('boardId') && json['boardId'] != null
      //     ? BoardModel.fromJSON(json['boardId'])
      //     : BoardModel.fromJSON({}) ,
      classId: json.containsKey('classId') && json['classId'] != null
          ? ClassModel.fromJSON(json['classId'])
          : ClassModel.fromJSON({}),
      subjectId: json.containsKey('subjectId') && json['subjectId'] != null
          ? SubjectModel.fromJSON(json['subjectId'])
          : SubjectModel.fromJSON({}),
      categoryId : json.containsKey('categoryId') && json['categoryId'] != null
          ? FlashcardAndEbookCategoryModel.fromJSON(json['categoryId'])
          : FlashcardAndEbookCategoryModel.fromJSON({}),
      title : json.containsKey('title') && json['title'] != null ? json['title'] : 'NA',
      thumbnail : json.containsKey('thumbnail') && json['thumbnail'] != null ? json['thumbnail'] : 'NA',
      description : json.containsKey('description') && json['description'] != null ? json['description'] : '',
      theme : json.containsKey('theme') && json['theme'] != null ? json['theme'] : 'NA',
      tags : json.containsKey('tags') && json['tags'] != null ? json['tags'].cast<String>() : <String>[],
      accessibility : json.containsKey('accessibility') && json['accessibility'] != null ? json['accessibility'].cast<String>() : <String>[],
      isPaid : json.containsKey('pricing') && json['pricing'] != null ? json['pricing'] == 'Paid' : false,
      isPortrait : json.containsKey('orientation') && json['orientation'] != null ? json['orientation'] == 'Portrait' : true,
      flashcards: json.containsKey('flashcards') && json['flashcards'] != null
          ? json['flashcards'].map((e) => FlashcardModel.fromJSON(e)).toList().cast<FlashcardModel>()
          : <FlashcardModel>[],
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = classId.toJson();
    data['subjectId'] = subjectId.toJson();
    data['categoryId'] = categoryId.toJson();
    data['title'] = title;
    data['thumbnail'] = thumbnail;
    data['description'] = description;
    data['theme'] = theme;
    data['tags'] = tags;
    data['accessibility'] = accessibility;
    data['pricing'] = isPaid? 'Paid': 'Unpaid';
    data['orientation'] = isPortrait? 'Portrait': 'Landscape';
    data['flashcards'] = flashcards.map((e) => e.toJson()).toList();
    data['createdAt'] = createdAt.toString();
    data['updatedAt'] = updatedAt.toString();
    return data;
  }
}

class FlashcardModel{
  final FlashcardSideModel front;
  final FlashcardSideModel? back;
  final SlideAnimationType transition;

  FlashcardModel({
    required this.front,
    required this.back,
    required this.transition,
  });
  
  factory FlashcardModel.fromJSON(Map<String,dynamic> json){

    SlideAnimationType animation = SlideAnimationType.fade;
    if(json.containsKey('nextAnimation')
        && json['nextAnimation'] != null
        && SlideAnimationType.values.any((element) => element.name == json['nextAnimation'])
    ){
      animation = SlideAnimationType.values.firstWhere((element) => element.name == json['nextAnimation']);
    }

    return FlashcardModel(
      front: json.containsKey('front') && json['front'] != null ? FlashcardSideModel.fromJSON(json['front']) : FlashcardSideModel.fromJSON({}),
      back: json.containsKey('back') ? FlashcardSideModel.fromJSON(json['back']) : null,
      transition: animation
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['nextAnimation'] = transition.name;
    data['front'] = front.toJson();
    data['back'] = back?.toJson();
    return data;
  }
}

class FlashcardSideModel{
  String imageMain,
  videoURL,
  videoId,
  imageURL,
  imageId,
  audioURL,
  audioId,
  threeDURL,
  threeDId,
  contentId;
  final int duration;

  FlashcardSideModel({
    required this.imageMain,
    required this.videoURL,
    required this.videoId,
    required this.imageURL,
    required this.imageId,
    required this.audioURL,
    required this.audioId,
    required this.threeDURL,
    required this.threeDId,
    required this.contentId,
    required this.duration
  });

  factory FlashcardSideModel.fromJSON(Map<String,dynamic> json){
    return FlashcardSideModel(
      imageMain : json.containsKey('image_main') && json['image_main'] != null ? json['image_main'] : 'NA',
      videoURL : json.containsKey('videoUrl') && json['videoUrl'] != null ? json['videoUrl'] : 'NA',
      videoId : json.containsKey('videoContentId') && json['videoContentId'] != null ? json['videoContentId'] : 'NA',
      imageURL : json.containsKey('imageUrl') && json['imageUrl'] != null ? json['imageUrl'] : 'NA',
      imageId : json.containsKey('imageContentId') && json['imageContentId'] != null ? json['imageContentId'] : 'NA',
      audioURL : json.containsKey('audioUrl') && json['audioUrl'] != null ? json['audioUrl'] : 'NA',
      audioId : json.containsKey('audioContentId') && json['audioContentId'] != null ? json['audioContentId'] : 'NA',
      threeDURL : json.containsKey('3dUrl') && json['3dUrl'] != null ? json['3dUrl'] : 'NA',
      threeDId : json.containsKey('3dContentId') && json['3dContentId'] != null ? json['3dContentId'] : 'NA',
      contentId : json.containsKey('contentCardId') && json['contentCardId'] != null ? json['contentCardId'] : 'NA',
      duration : json.containsKey('durationInSec') && json['durationInSec'] != null ? int.tryParse((json['durationInSec'] * 1000).toString())??3000 : 3000,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['image_main'] = imageMain;
    data['videoUrl'] = videoURL;
    data['videoContentId'] = videoId;
    data['imageUrl'] = imageURL;
    data['imageContentId'] = imageId;
    data['audioUrl'] = audioURL;
    data['audioContentId'] = audioId;
    data['3dUrl'] = threeDURL;
    data['3dContentId'] = threeDId;
    data['contentCardId'] = contentId;
    data['durationInSec'] = duration;
    return data;
  }
}

Color getColor(String c, {int opacity = 100}){
  opacity = (( opacity / 100 ) * 0xFF000000).ceil();
  return Color(opacity + (int.tryParse(c.substring(1), radix: 16)??0xFFFFFF) );
}

enum SlideAnimationType {
  fade('fade'),
  scale('scale'),
  rotate('rotate');

  final String name;
  const SlideAnimationType(this.name);
}

class AssignedFlashcardModel{
  final String id;
  final String branch;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int totalTeacherLicense;
  final List<AssignedSectionModel> sections;
  final AssignedFlashcardBundle bundle;

  AssignedFlashcardModel({
    required this.id,
    required this.branch,
    required this.createdAt,
    required this.updatedAt,
    required this.totalTeacherLicense,
    required this.sections,
    required this.bundle,
  });

  factory AssignedFlashcardModel.fromJSON(Map<String,dynamic> json){
    return AssignedFlashcardModel(
      id: json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      branch: json.containsKey('branch') && json['branch'] != null ? json['branch'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
      totalTeacherLicense: json.containsKey('totalTeacherLicense') && json['totalTeacherLicense'] != null ? int.tryParse(json['totalTeacherLicense'].toString())??-1 : -1,
      sections: json.containsKey('sections') && json['sections'] != null 
          ? json['sections'].map((e) => AssignedSectionModel.fromJSON(e)).toList().cast<AssignedSectionModel>()
          : <AssignedSectionModel>[],
      bundle: json.containsKey('bundle') && json['bundle'] != null
          ? AssignedFlashcardBundle.fromJSON(json['bundle'])
          : AssignedFlashcardBundle.fromJSON({}),
    );
  }

}

class AssignedFlashcardBundle{
  final String id;
  final String name;
  final String description;
  final String boardId;
  final String classId;
  final List<String> courseCategoryIds;
  final String subjectId;
  final List<String> accessibility;
  final List<String> courses;
  final List<String> modules;
  final String status;
  final String createdBy;
  final String updatedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String thumbnail;
  final String versionId;
  final List<String> ebook;
  final List<String> ebookSeries;
  final List<FlashcardSetModel> flashcardSets;

  AssignedFlashcardBundle({
    required this.id,
    required this.name,
    required this.description,
    required this.boardId,
    required this.classId,
    required this.courseCategoryIds,
    required this.subjectId,
    required this.accessibility,
    required this.courses,
    required this.modules,
    required this.status,
    required this.createdBy,
    required this.updatedBy,
    required this.createdAt,
    required this.updatedAt,
    required this.thumbnail,
    required this.versionId,
    required this.ebook,
    required this.ebookSeries,
    required this.flashcardSets,
  });

  factory AssignedFlashcardBundle.fromJSON(Map<String,dynamic> json){
    return AssignedFlashcardBundle(
        id : json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
        name : json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
        description : json.containsKey('description') && json['description'] != null ? json['description'] : 'NA',
        boardId : json.containsKey('boardId') && json['boardId'] != null ? json['boardId'] : 'NA',
        classId : json.containsKey('classId') && json['classId'] != null ? json['classId'] : 'NA',
        courseCategoryIds : json.containsKey('courseCategoryId') && json['courseCategoryId'] != null ? json['courseCategoryId'].cast<String>() : <String>[],
        subjectId : json.containsKey('subjectId') && json['subjectId'] != null ? json['subjectId'] : 'NA',
        accessibility : json.containsKey('accessibility') && json['accessibility'] != null ? json['accessibility'].cast<String>() : <String>[],
        courses : json.containsKey('courses') && json['courses'] != null ? json['courses'].cast<String>() : <String>[],
        modules : json.containsKey('modules') && json['modules'] != null ? json['modules'].cast<String>() : <String>[],
        status : json.containsKey('status') && json['status'] != null ? json['status'] : 'NA',
        createdBy : json.containsKey('createdBy') && json['createdBy'] != null ? json['createdBy'] : 'NA',
        updatedBy : json.containsKey('updatedBy') && json['updatedBy'] != null ? json['updatedBy'] : 'NA',
        createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
        updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
        thumbnail : json.containsKey('thumbnail') && json['thumbnail'] != null ? json['thumbnail'] : 'NA',
        versionId : json.containsKey('versionId') && json['versionId'] != null ? json['versionId'] : 'NA',
        ebook : json.containsKey('ebook') && json['ebook'] != null ? json['ebook'].cast<String>() : <String>[],
        ebookSeries : json.containsKey('ebookSeries') && json['ebookSeries'] != null ? json['ebookSeries'].cast<String>() : <String>[],
        flashcardSets : json.containsKey('flashCardSet') && json['flashCardSet'] != null
            ? json['flashCardSet'].map((e) => FlashcardSetModel.fromJSON(e)).toList().cast<FlashcardSetModel>()
            : <FlashcardSetModel>[],
    );
  }

}

class AssignedSectionModel{
  final String teacherId;
  final String id;
  final String name;
  final bool viewCourse;
  final bool assignCourse;
  final bool updateCourse;

  AssignedSectionModel({
    required this.teacherId,
    required this.id,
    required this.name,
    required this.viewCourse,
    required this.assignCourse,
    required this.updateCourse,
  });
  
  factory AssignedSectionModel.fromJSON(Map<String,dynamic> json){
    String id = '';
    String name = '';
    if (json.containsKey('sectionId') && json['sectionId'] != null && json['sectionId'] is Map){
      id = json['sectionId'].containsKey('_id') && json['sectionId']['_id'] != null ? json['sectionId']['_id'] : 'NA';
      name = json['sectionId'].containsKey('sectionName') && json['sectionId']['sectionName'] != null ? json['sectionId']['sectionName'] : 'NA';
    }
    
    return AssignedSectionModel(
      teacherId : json.containsKey('teacherId') && json['teacherId'] != null ? json['teacherId'] : 'NA',
      id : id,
      name : name,
      viewCourse : json.containsKey('viewCourse') && json['viewCourse'] != null ? json['viewCourse'] : true,
      assignCourse : json.containsKey('assignCourse') && json['assignCourse'] != null ? json['assignCourse'] : true,
      updateCourse : json.containsKey('updateCourse') && json['updateCourse'] != null ? json['updateCourse'] : true,
    );
  }
  
}