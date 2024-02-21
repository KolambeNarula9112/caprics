import 'package:flutter/material.dart';

class CourseKnowledgeGained {
  CourseKnowledgeGained({
    required this.name,
    required this.points,
    required this.id,
  });
  late final String name;
  late final int points;
  late final String id;

  CourseKnowledgeGained.fromJson(Map<String, dynamic> json){
    name = json['name'] ?? 'name';
    points = json['points'] ?? 'points';
    id = json['_id'] ?? 'id';
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['points'] = points;
    data['_id'] = id;
    return data;
  }
}