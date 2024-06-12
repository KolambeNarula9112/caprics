import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';

class QuestionModel {
  String? id,
      board,
      subject,
      grade,
      course,
      concept,
      questionType,
      questionText,
      questionImage,
      explanationText,
      explanationImage,
      hintText,
      questionForm;
  late int canvasWidth, canvasHeight;
  TaxanomyModel? taxonomy;
  TopicModelForQM? topicModel;
  DifficultyLevelQuestionScore? difficultyLevel, questionScore;
  List<Response> responses = [];
  ExtraDetails? extraDetails;

  QuestionModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    board = json['board'];
    subject = json['subject'];
    grade = json['class'];
    course = json['course'];
    concept = json['concept'];
    questionType = json['questionType'];
    questionText = json['questionText'];
    questionImage = json['questionImage'];
    explanationText = json['explanationText'];
    explanationImage = json['explanationImage'];
    hintText = json['hintText'];
    questionForm = json['questionForm'];
    canvasWidth = json['canvasWidth'];
    canvasHeight = json['canvasHeight'];
    if(json['taxonomy'] != null) {
      taxonomy = TaxanomyModel.fromJson(json['taxonomy']);
    }
    if(json['topic'] != null) {
      topicModel = TopicModelForQM.fromJson(json['topic']);
    }
    if(json['difficultyLevel'] != null) {
      difficultyLevel = DifficultyLevelQuestionScore.fromJson(json['difficultyLevel']);
    }
    if(json['questionScore'] != null) {
      questionScore = DifficultyLevelQuestionScore.fromJson(json['questionScore']);
    }
    if(json['responses'] != null) {
      responses = List.from(json['responses']).map((e) => Response.fromJson(e)).toList();
    }
    if(json['extraDetails'] != null) {
      extraDetails = ExtraDetails.fromJson(json['extraDetails']);
    }
  }
}

class TopicModelForQM {
  String? id, courseId, topicName;
  List<ConceptForQM> concepts = [];
  int? weightage;

  TopicModelForQM.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    courseId = json['courseId'];
    topicName = json['topicName'];
    weightage = json['weightage'];
    if(json['concepts'] != null) {
      concepts = List.from(json['concepts']).map((e) => ConceptForQM.fromJson(e)).toList();
    }
  }
}

class ConceptForQM {
  String? conceptName, id;
  int? weightage;

  ConceptForQM.fromJson(Map<String, dynamic> json) {
    conceptName = json['conceptName'];
    weightage = json['weightage'];
    id = json['_id'];
  }
}

class DifficultyLevelQuestionScore {
  String? id, code;

  DifficultyLevelQuestionScore({this.id, this.code});

  DifficultyLevelQuestionScore.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['code'] = code;
    return data;
  }
}

class Response {
  String? id, responseText, responseImage, answerText, answerImage;
  late bool isCorrect;

  Response.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    responseText = json['responseText'];
    responseImage = json['responseImage'];
    answerText = json['answerText'];
    answerImage = json['answerImage'];
    isCorrect = json['isCorrect'] ?? false;
  }
}

class ExtraDetails {
  int? maxWordCount;
  List<KeywordsAndSentences> keywords = [], sentences = [];
  List<Point> points = [];

  ExtraDetails.fromJson(Map<String, dynamic> json) {
    maxWordCount = json['maxWordCount'];
    if(json['keywords'] != null) {
      keywords = List.from(json['keywords']).map((e) => KeywordsAndSentences.fromJson(e)).toList();
    }
    if(json['sentences'] != null) {
      sentences = List.from(json['sentences']).map((e) => KeywordsAndSentences.fromJson(e)).toList();
    }
    if(json['points'] != null) {
      points = List.from(json['points']).map((e) => Point.fromJson(e)).toList();
    }
  }
}

class KeywordsAndSentences {
  String? name, id;
  int? weightage;
  
  KeywordsAndSentences.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    weightage = json['weightage'];
  }
}

class Point {
  String? x, y, answerText, id;
  late final bool isCorrect;

  Point.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    x = json['x'];
    y = json['y'];
    isCorrect = json['isCorrect'] ?? false;
    answerText = json['answerText'];
  }
}


