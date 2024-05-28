import 'package:caprics/models/questionManagementModels/question_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getAllQuestions() async {
  List<QuestionModel> questions = [];
  APICalls apiCalls = APICalls(path: APIPath.getAllQuestion);
  Map<String, dynamic> response = await apiCalls.getData(withHeader: true);
  if(response.containsKey('questions')) {
    questions = List.from(response['questions']).map((e) => QuestionModel.fromJson(e)).toList();
    debugPrint('total questions: ${questions.length}');
  }
  return questions;
}