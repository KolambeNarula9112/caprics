import 'dart:ui';

import '../colors/colors.dart';

enum TransitionType {
  slideFront('SlideFront'),
  slideFrontRight('SlideFrontRight'),
  topBack('TopBack'),
  bottomTop('BottomTop');

  final String name;
  const TransitionType(this.name);
}

class FlashcardCategoryModel{
  final String id;
  final BoardModel boardId;
  final ClassModel classId;
  final SubjectModel subjectId;
  final String name;
  final Color color1;
  final Color color2;
  final String addedBy;
  final String updatedBy;
  final DateTime updatedAt;
  final DateTime createdAt;


  FlashcardCategoryModel({
    required this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.name,
    required this.color1,
    required this.color2,
    required this.addedBy,
    required this.updatedBy,
    required this.updatedAt,
    required this.createdAt,
  });

  factory FlashcardCategoryModel.fromJSON(Map<String,dynamic> json){
    return FlashcardCategoryModel(
      id: json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      boardId: json.containsKey('boardId') && json['boardId'] != null
          ? BoardModel.fromJSON(json['boardId'])
          : BoardModel.fromJSON({}) ,
      classId: json.containsKey('classId') && json['classId'] != null
          ? ClassModel.fromJSON(json['classId'])
          : ClassModel.fromJSON({}),
      subjectId: json.containsKey('subjectId') && json['subjectId'] != null
          ? SubjectModel.fromJSON(json['subjectId'])
          : SubjectModel.fromJSON({}),
      name: json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
      color1: json.containsKey('color1') && json['color1'] != null ? getColor(json['color1']) : category1Light,
      color2: json.containsKey('color2') && json['color2'] != null ? getColor(json['color2']) : category1Light,
      addedBy: json.containsKey('addedBy') && json['addedBy'] != null ? json['addedBy'] : 'NA',
      updatedBy: json.containsKey('updatedBy') && json['updatedBy'] != null ? json['updatedBy'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
    );
  }
}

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
}

class CategoryModel{
  final String id;
  final String boardId;
  final String classId;
  final String subjectId;
  final String name;
  final Color color1;
  final Color color2;
  final String addedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String updatedBy;

  CategoryModel({
    required this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.name,
    required this.color1,
    required this.color2,
    required this.addedBy,
    required this.createdAt,
    required this.updatedAt,
    required this.updatedBy,
  });

  factory CategoryModel.fromJSON(Map<String,dynamic> json){
    return CategoryModel(
      id : json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      boardId : json.containsKey('boardId') && json['boardId'] != null ? json['boardId'] : 'NA',
      classId : json.containsKey('classId') && json['classId'] != null ? json['classId'] : 'NA',
      subjectId : json.containsKey('subjectId') && json['subjectId'] != null ? json['subjectId'] : 'NA',
      name : json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
      color1: json.containsKey('color1') && json['color1'] != null ? getColor(json['color1']) : category1Light,
      color2: json.containsKey('color2') && json['color2'] != null ? getColor(json['color2']) : category1Light,
      addedBy : json.containsKey('addedBy') && json['addedBy'] != null ? json['addedBy'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
      updatedBy : json.containsKey('updatedBy') && json['updatedBy'] != null ? json['updatedBy'] : 'NA',
    );
  }

}

class FlashcardSetModel{
  final String id;
  final BoardModel boardId;
  final ClassModel classId;
  // final SubjectModel subjectId;
  final CategoryModel categoryId;
  final String title;
  final String thumbnail;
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
    // required this.subjectId,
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
      boardId: json.containsKey('boardId') && json['boardId'] != null
          ? BoardModel.fromJSON(json['boardId'])
          : BoardModel.fromJSON({}) ,
      classId: json.containsKey('classId') && json['classId'] != null
          ? ClassModel.fromJSON(json['classId'])
          : ClassModel.fromJSON({}),
      // subjectId: json.containsKey('subjectId') && json['subjectId'] != null
      //     ? SubjectModel.fromJSON(json['subjectId'])
      //     : SubjectModel.fromJSON({}),
      categoryId : json.containsKey('categoryId') && json['categoryId'] != null
          ? CategoryModel.fromJSON(json['categoryId'])
          : CategoryModel.fromJSON({}),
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
}

class FlashcardModel{
  final FlashcardSideModel front;
  final FlashcardSideModel back;
  final TransitionType transition;

  FlashcardModel({
    required this.front,
    required this.back,
    required this.transition,
  });
  
  factory FlashcardModel.fromJSON(Map<String,dynamic> json){
    return FlashcardModel(
      front: json.containsKey('front') && json['front'] != null ? FlashcardSideModel.fromJSON(json['front']) : FlashcardSideModel.fromJSON({}),
      back: json.containsKey('back') && json['back'] != null ? FlashcardSideModel.fromJSON(json['back']) : FlashcardSideModel.fromJSON({}),
      transition: json.containsKey('nextAnimation') && json['nextAnimation'] != null
          ? TransitionType.values.firstWhere((element) => element.name == json['nextAnimation'])
          : TransitionType.slideFront
    );
  }
}

class FlashcardSideModel{
  final String imageMain;
  final String videoURL;
  final String videoId;
  final String imageURL;
  final String imageId;
  final String audioURL;
  final String audioId;
  final String threeDURL;
  final String threeDId;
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
      duration : json.containsKey('durationInSec') && json['durationInSec'] != null ? json['durationInSec'] : 3,
    );
  }
}

Color getColor(String c){
  return Color(0xFF000000 + int.parse(c.substring(1), radix: 16));
}