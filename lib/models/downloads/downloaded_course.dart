import 'package:caprics/models/courseModels/course_knowledge_gained.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';

class DownloadedCourse {
  String? id, className,
      subjectName,
      subjectColorCode,
      courseName,
      thumbnailPath,
      durationUnit,
      outcome;
  List<String> topicDurationUnitAliases = [];
  int? durationValue;
  List<TopicModel> topics = [];
  List<CourseKnowledgeGained> knowledgeGained = [];
  CourseCategory? courseCategory;

  DownloadedCourse({
    this.id,
    this.className,
    this.subjectName,
    this.subjectColorCode,
    this.courseName,
    this.thumbnailPath,
    this.durationUnit,
    this.outcome,
    required this.topicDurationUnitAliases,
    this.durationValue,
    required this.topics,
    required this.knowledgeGained,
    this.courseCategory
  });

  DownloadedCourse.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    className = json['classId'];
    subjectName = json['subjectId'];
    subjectColorCode = json['subjectColorCode'];
    courseName = json['name'];
    durationUnit = json['durationUnit'];
    durationValue = json['durationValue'];
    outcome = json['outcome'];
    topicDurationUnitAliases = json['topicDurationAliases'].cast<String>();
    if (json['knowledgeGained'] != null) {
      knowledgeGained = List.from(json['knowledgeGained'])
          .map((e) => CourseKnowledgeGained.fromJson(e))
          .toList();
    }
    if (json['topics'] != null) {
      topics = List.from(json['topics']).map((e) => TopicModel.fromJson(e)).toList();
    }
    if(json['courseCategoryId'] != null) {
      courseCategory = CourseCategory.fromJson(json['courseCategoryId']);
    }
    thumbnailPath = json['fileName'];
    // downloadThumbnail(json);
  }

  // void downloadThumbnail(Map<String, dynamic> json) async {
  //   await getFile(json['fileName']).then((value) {
  //     thumbnailPath = value;
  //   });
  // }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['classId'] = className;
    data['subjectId'] = subjectName;
    data['subjectColorCode'] = subjectColorCode;
    data['name'] = courseName;
    data['durationUnit'] = durationUnit;
    data['durationValue'] = durationValue;
    data['outcome'] = outcome;
    data['topicDurationAliases'] = topicDurationUnitAliases;
    if(knowledgeGained.isNotEmpty) {
      data['knowledgeGained'] = knowledgeGained.map((e) => e.toJson()).toList();
    }
    if(topics.isNotEmpty) {
      data['topics'] = topics.map((e) => e.toJson()).toList();
    }
    if(courseCategory != null) {
      data['courseCategoryId'] = courseCategory!.toJson();
    }
    data['fileName'] = thumbnailPath;
    return data;
  }
}

class CourseCategory {
  String? iconPath, categoryName, colorCode;

  CourseCategory({this.categoryName, this.iconPath, this.colorCode});

  CourseCategory.fromJson(Map<String, dynamic> json) {
    categoryName = json['categoryName'];
    colorCode = json['colorCode'];
    iconPath = json['iconPath'];
  }


  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['iconPath'] = iconPath;
    data['categoryName'] = categoryName;
    data['colorCode'] = colorCode;
    return data;
  }
}

class TopicModel {
  int? duration;
  String? topicName, learningObjective;
  List<SkillsMethodologies> skills = [];
  List<SkillsMethodologies> methodologies = [];
  List<Subtopic> subtopics = [];

  TopicModel({
    this.duration,
    this.topicName,
    this.learningObjective,
    required this.skills,
    required this.methodologies,
    required this.subtopics
  });

  TopicModel.fromJson(Map<String, dynamic> json) {
    duration = json['duration'] ?? -1;
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    if (json['skills'] != null) {
      skills = List.from(json['skills'])
          .map((e) => SkillsMethodologies.fromJson(e))
          .toList();
    }
    if (json['methodologies'] != null) {
      methodologies = List.from(json['methodologies'])
          .map((e) => SkillsMethodologies.fromJson(e))
          .toList();
    }
    if(json['subTopics'] != null) {
      subtopics = List.from(json['subTopics'])
          .map((e) => Subtopic.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['duration'] = duration;
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    if (skills.isNotEmpty) {
      data['skills'] = skills.map((e) => e.toJson()).toList();
    }
    if (methodologies.isNotEmpty) {
      data['methodologies'] = methodologies.map((e) => e.toJson()).toList();
    }
    if(subtopics.isNotEmpty) {
      data['subTopics'] = subtopics.map((e) => e.toJson()).toList();
    }

    return data;
  }
}

class SkillsMethodologies {
  String? name, fileName, id, colorCode;

  SkillsMethodologies({this.id, this.name, this.fileName, this.colorCode});


  SkillsMethodologies.fromJson(Map<String, dynamic> json) {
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

class Subtopic {
  String? subtopicName, description;
  List<Tab> tabs = [];

  Subtopic({this.subtopicName, required this.tabs, this.description});

  Subtopic.fromJson(Map<String, dynamic> json) {
    subtopicName = json['name'];
    description = json['description'];
    if(json['tabs'] != null || json['tabs'].isNotEmpty) {
      tabs = List.from(json['tabs']).map((e) => Tab.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = subtopicName;
    data['description'] = description;
    if(tabs.isNotEmpty) {
      data['tabs'] = tabs.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class Tab {
  String? name;
  List<DownloadPageModel> pages = [];

  Tab({this.name, required this.pages});

  Tab.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    if(json['page'] != null) {
      pages = List.from(json['page']).map((e) => DownloadPageModel.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    if(pages.isNotEmpty) {
      data['page'] = List.from(pages.map((e) => e.toJson()));
    }
    return data;
  }

}

class DownloadPageModel {
  String? type;
  late int priorityOrder;
  Content? content;

  DownloadPageModel({this.type, required this.priorityOrder, this.content});

  DownloadPageModel.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    priorityOrder = json['priorityOrder'];
    if(json['content'] != null) {
      content = Content.fromJson(json['content']);
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['type'] = type;
    data['priorityOrder'] = priorityOrder;
    if(content != null) {
      data['content'] = content!.toJson();
    }
    return data;
  }
}

class Content {
  String? file, text, textContent, code, caption, image, html, domainId, taxonomyId;
  List table = [];
  List images = [], captions = [], list = [];

  Content({
    this.file,
    this.text,
    this.textContent,
    this.code,
    this.caption,
    this.image,
    this.html,
    required this.table,
    this.images = const  [],
    this.captions = const [],
    required this.list,
    this.domainId,
    this.taxonomyId
  });

  Content.fromJson(Map<String, dynamic> json) {
    // if(json['file'] != null) {
    //   getFile(json['file']).then((value) {
    //     file = value;
    //   });
    // }
    file = json['file'];
    text = json['text'];
    textContent = json['textContent'];
    code = json['code'];
    html = json['html'];

    if(json['table'] != null) {
      table = json['table'];
    }

    if(json['caption'] != null) {
      debugPrint('######## 1.1');
      if(json['caption'].runtimeType == String) {
        debugPrint('######## 1.2');
        caption = json['caption'];
      }else {
        debugPrint('######## 1.3');
        captions = json['caption'].cast<String>();
        debugPrint('######## captions $captions');
      }
    }
    if(json['image'] != null) {
      debugPrint('######## 2.1');
      if(json['image'].runtimeType == String) {
        debugPrint('######## 2.2');
        image = json['image'];
        // getFile(json['image']).then((value) {
        //   image = value;
        // });
      } else {
        debugPrint('######## 2.3');
        images = json['image'];
        debugPrint('######## captions $captions');
        // for(var imag in json['image']) {
        //   getFile(imag).then((value) => images.add(value));
        // }
      }
    }
    if(json['list'] != null) {
      list = json['list'].cast<String>();
    }
    if(json['domainId'] != null) {
      domainId = json['domainId'];
      // domain = Domain.fromJson(json['domainId']);
    }
    if(json['taxonomyId'] != null) {
      taxonomyId = json['taxonomyId'];
      // taxonomy = Taxonomy.fromJson(json['taxonomyId']);
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['file'] = file;
    data['text'] = text;
    data['textContent'] = textContent;
    data['code'] = code;
    data['caption'] = caption;
    data['image'] = image;
    data['html'] = html;
    if(table.isNotEmpty) {
      data['table'] = table;
    }
    data['image'] = images;
    data['caption'] = captions;
    data['list'] = list;
    if(domainId != null) {
      data['domainId'] = domainId;
    }
    if(taxonomyId != null) {
      data['taxonomyId'] = taxonomyId;
    }
    return data;
  }

}

class Domain {
  String? iconPath, name;

  Domain({
    this.name,
    this.iconPath,
  });

  Domain.fromJson(Map<String, dynamic> json) {
    downloadDomainIcon(json);
  }

  downloadDomainIcon(Map<String, dynamic> json) async {
    await getFile(json['iconPath']).then((value) {
      iconPath = value;
      name = json['name'];
    });
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['iconPath'] = iconPath;
    data['name'] = name;
    return data;
  }
}

class Taxonomy {
  String? iconPath, name, colorCode;

  Taxonomy({
    this.name,
    this.iconPath,
    this.colorCode
  });

  Taxonomy.fromJson(Map<String, dynamic> json) {
    downloadTaxonomyIcon(json);
  }

  downloadTaxonomyIcon(Map<String, dynamic> json) async {
    await getFile(json['iconPath']).then((value) {
      iconPath = value;
      name = json['name'];
      colorCode = json['colorCode'];
    });
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['iconPath'] = iconPath;
    data['name'] = name;
    return data;
  }
}


Future<String> getFile(url) async {
  String filePath = '';
  await FileDownloader.downloadFile(
      url: url.contains('s3')?
      url:
      Constants.capricsUploadsAPI + url,
      name: url,
      notificationType: NotificationType.disabled,
      downloadDestination: DownloadDestinations.appFiles,
      onProgress: (String? fileName, double progress) {
        debugPrint('FILE HAS PROGRESS $progress');
      },
      onDownloadCompleted: (String path) {
        debugPrint('FILE DOWNLOADED TO PATH: $path');
      },
      onDownloadError: (String error) {
        debugPrint('DOWNLOAD ERROR: $error');
      }
  ).then((value) {
    if(value != null) {
      filePath = value.path;
    }
  });
  // filePath.replaceAll(from, replace)

  return filePath;
}
