import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/flashcard_models.dart';
import 'package:flutter/material.dart';

class FlashcardAndEbookCategoryModel{
  final String id;
  final String boardId;
  final String classId;
  final String subjectId;
  final String name, categoryName;
  final Color color1;
  final Color color2;
  final String addedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String updatedBy;

  String get catName => name == 'NA' ? categoryName : name;

  FlashcardAndEbookCategoryModel({
    required this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.name,
    required this.categoryName,
    required this.color1,
    required this.color2,
    required this.addedBy,
    required this.createdAt,
    required this.updatedAt,
    required this.updatedBy,
  });

  factory FlashcardAndEbookCategoryModel.fromJSON(Map<String,dynamic> json){
    return FlashcardAndEbookCategoryModel(
      id : json.containsKey('_id') && json['_id'] != null ? json['_id'] : 'NA',
      boardId : json.containsKey('boardId') && json['boardId'] != null ? json['boardId'] : 'NA',
      classId : json.containsKey('classId') && json['classId'] != null ? json['classId'] : 'NA',
      subjectId : json.containsKey('subjectId') && json['subjectId'] != null ? json['subjectId'] : 'NA',
      name : json.containsKey('name') && json['name'] != null ? json['name'] : 'NA',
      categoryName : json.containsKey('categoryName') && json['categoryName'] != null ? json['categoryName'] : 'NA',
      color1: json.containsKey('color1') && json['color1'] != null ? getColor(json['color1']) : category1Light,
      color2: json.containsKey('color2') && json['color2'] != null ? getColor(json['color2']) : category1Light,
      addedBy : json.containsKey('addedBy') && json['addedBy'] != null ? json['addedBy'] : 'NA',
      createdAt: json.containsKey('createdAt') && json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(2024) : DateTime(2024),
      updatedAt: json.containsKey('updatedAt') && json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(2024) : DateTime(2024),
      updatedBy : json.containsKey('updatedBy') && json['updatedBy'] != null ? json['updatedBy'] : 'NA',
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = classId;
    data['subjectId'] = subjectId;
    data['name'] = name;
    data['categoryName'] = categoryName;
    // data['color1']
    // data['color2']
    data['addedBy'] = addedBy.toString();
    data['createdAt'] = createdAt.toString();
    data['updatedAt'] = updatedAt.toString();
    data['updatedBy'] = updatedBy.toString();
    return data;
  }

}