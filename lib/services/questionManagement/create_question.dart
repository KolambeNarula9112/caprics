import 'dart:convert';

import 'package:caprics/main.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';


createQuestion(Map<String, dynamic> formData) async {
  // debugPrint('!@# body $formData');
  var request = http.MultipartRequest(
    'POST', Uri.parse(Constants.capricsBaseAPI + APIPath.createQuestion)
  );

  request.headers.addAll({
    "Authorization": "Bearer ${Constants.accessTokenValue}",
    "Content-type": "multipart/form-data"
  });

  Map<String, String> multipartRequestBody = {
    "canvasWidth": '250',
    "canvasHeight": '350',
    'board': formData['board'],
    'subject': formData['subject'],
    'class': formData['class'],
    'questionType': formData['questionType'],
  };
  if(formData.containsKey('course')) {
    multipartRequestBody.addAll({'course': formData['course']});
  }
  if(formData.containsKey('topic')) {
    multipartRequestBody.addAll({'topic': formData['topic']});
  }
  if(formData.containsKey('concept')) {
    multipartRequestBody.addAll({'concept': formData['concept']});
  }
  if(formData.containsKey('taxonomy')) {
    multipartRequestBody.addAll({'taxonomy': formData['taxonomy']});
  }
  if(formData.containsKey('difficultyLevel')) {
    multipartRequestBody.addAll({'difficultyLevel': formData['difficultyLevel']});
  }
  if(formData.containsKey('questionForm')) {
    multipartRequestBody.addAll({'questionForm': formData['questionForm']});
  }
  if(formData.containsKey('questionScore')) {
    multipartRequestBody.addAll({'questionScore': formData['questionScore']});
  }
  if(formData.containsKey('questionType')) {
    multipartRequestBody.addAll({'questionType': formData['questionType']});
  }
  multipartRequestBody.addAll({'questionText': formData['questionText']});
  if(formData.containsKey('responses')) {
    multipartRequestBody.addAll({'responses': jsonEncode(formData['responses'])});
  }
  if(formData.containsKey('explanationText')) {
    multipartRequestBody.addAll({'explanationText': jsonEncode(formData['explanationText'])});
  }
  if(formData.containsKey('hintText')) {
    multipartRequestBody.addAll({'hintText': jsonEncode(formData['hintText'])});
  }

  if(formData.containsKey('extraDetails')) {
    multipartRequestBody.addAll({'extraDetails': jsonEncode(formData['extraDetails'])});
  }

  request.fields.addAll(multipartRequestBody);
  if(formData.containsKey('questionImage')) {
    request.files.add(http.MultipartFile(
      'questionImage',
      formData['questionImage']!.readAsBytes().asStream(),
      formData['questionImage']!.lengthSync(),
      filename: formData['questionImage']!.path,
      contentType: MediaType('image', 'jpeg'),
    ));
  }

  if(formData.containsKey('responseImages')) {
    for(var image in formData['responseImages']) {
      request.files.add(http.MultipartFile(
        'responseImages',
        image!.readAsBytes().asStream(),
        image!.lengthSync(),
        filename: image!.path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }
  }

  if(formData.containsKey('answerImages')) {
    for(var image in formData['answerImages']) {
      request.files.add(http.MultipartFile(
        'answerImages',
        image!.readAsBytes().asStream(),
        image!.lengthSync(),
        filename: image!.path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }
  }

  if(formData.containsKey('explanationImage')) {
    request.files.add(http.MultipartFile(
      'explanationImage',
      formData['explanationImage']!.readAsBytes().asStream(),
      formData['explanationImage']!.lengthSync(),
      filename: formData['explanationImage']!.path,
      contentType: MediaType('image', 'jpeg'),
    ));
  }
  

  
  final http.StreamedResponse streamedResponse = await request.send();
  final http.Response response = await http.Response.fromStream(streamedResponse);
  // debugPrint('### ${response.body}');
  popScreen(navKey.currentState!.context);
}