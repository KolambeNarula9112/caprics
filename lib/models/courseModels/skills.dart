import 'package:flutter/material.dart';

class SkillsModel {
  SkillsModel({
    required this.name,
    required this.fileName,
    required this.id,
    this.colorCode
  });
  late final String name;
  late final String fileName;
  late final String id;
  String? colorCode;

  SkillsModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'];
    id = json['_id'];
    colorCode = json['colorCode'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['fileName'] = fileName;
    data['_id'] = id;
    data['colorCode'] = colorCode;
    return data;
  }
}