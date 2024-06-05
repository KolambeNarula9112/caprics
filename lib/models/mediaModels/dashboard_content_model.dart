import 'package:caprics/models/mediaModels/thumbnailAndDocumentModel.dart';

class DashboardContentPaginationDataModel {
  late final int total, page, pages;

  DashboardContentPaginationDataModel({required this.total, required this.page, required this.pages});

  DashboardContentPaginationDataModel.fromJson(var json) {
    total = json['total'] ?? 0;
    page = json['page'] ?? 0;
    pages = json['pages'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['page'] = page;
    data['pages'] = pages;
    return data;
  }
}

class DashboardContentModel {
  ThumbnailAndDocumentModel? thumbnail;
  ThumbnailAndDocumentModel? document;
  String? id;
  List<BoardId> boardId = [];
  List<ClassId> classId = [];
  List<SubjectId> subjectId = [];
  VersionId? versionId;
  String? title;
  String? description, priceAvailability;
  bool? includeInDigitalLibrary;
  String? contentUrl;
  List<String>? accessibility;
  ContentCategory? contentCategory;
  String? contentType;
  String? videoType;
  String? documentType;
  List<String>? tags;
  String? visibility;
  String? createdAt;
  String? createdByName;
  String? createdBy;
  int? v;

  DashboardContentModel({
    this.thumbnail,
    this.document,
    this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    this.versionId,
    this.title,
    this.description,
    this.includeInDigitalLibrary,
    this.priceAvailability,
    this.contentUrl,
    this.accessibility,
    this.contentCategory,
    this.contentType,
    this.videoType,
    this.documentType,
    this.tags,
    this.visibility,
    this.createdAt,
    this.createdByName,
    this.createdBy,
    this.v
  });

  DashboardContentModel.fromJson(Map<String, dynamic> json) {
    thumbnail = json['thumbnail'] != null
        ? ThumbnailAndDocumentModel.fromJson(json['thumbnail'])
        : null;
    document = json['document'] != null
        ? ThumbnailAndDocumentModel.fromJson(json['document'])
        : null;
    id = json['_id'];
    boardId = (json['boardId'] != null && json['boardId'].isNotEmpty)
        ? List.from(json['boardId']).map((e) => BoardId.fromJson(e)).toList() /*BoardId.fromJson(json['boardId'][0])*/ : [];
    classId = (json['classId'] != null && json['classId'].isNotEmpty)
        ? List.from(json['classId']).map((e) => ClassId.fromJson(e)).toList() /*ClassId.fromJson(json['classId'][0])*/ : [];
    subjectId = (json['subjectId'] != null && json['subjectId'].isNotEmpty)
        ? List.from(json['subjectId']).map((e) => SubjectId.fromJson(e)).toList() /*SubjectId.fromJson(json['subjectId'][0])*/ : [];
    versionId = json['versionId'] != null
        ? VersionId.fromJson(json['versionId'])
        : null;
    title = json['title'];
    description = json['description'];
    includeInDigitalLibrary = json['includeInDigitalLibrary'];
    priceAvailability = json['priceAvailability'];
    contentUrl = json['contentUrl'];
    accessibility = json['accessibility'].cast<String>();
    contentCategory = json['contentCategory'] != null
        ? ContentCategory.fromJson(json['contentCategory'])
        : null;
    contentType = json['contentType'];
    videoType = json['videoType'];
    documentType = json['documentType'];
    tags = json['tags'].cast<String>();
    visibility = json['visibility'];
    createdAt = json['createdAt'];
    createdByName = json['createdByName'];
    createdBy = json['createdBy'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (thumbnail != null) {
      data['thumbnail'] = thumbnail!.toJson();
    }
    if (document != null) {
      data['document'] = document!.toJson();
    }
    data['_id'] = id;
    if (boardId.isNotEmpty) {
      data['boardId'] = boardId.map((e) => e.toJson()).toList();
    }
    if (classId.isNotEmpty) {
      data['classId'] = classId.map((e) => e.toJson()).toList();
    }
    if (subjectId.isNotEmpty) {
      data['subjectId'] = subjectId.map((e) => e.toJson()).toList();
    }
    if (versionId != null) {
      data['versionId'] = versionId!.toJson();
    }
    data['title'] = title;
    data['description'] = description;
    data['includeInDigitalLibrary'] = includeInDigitalLibrary;
    data['priceAvailability'] = priceAvailability;
    data['contentUrl'] = contentUrl;
    data['accessibility'] = accessibility;
    if (contentCategory != null) {
      data['contentCategory'] = contentCategory!.toJson();
    }
    data['contentType'] = contentType;
    data['videoType'] = videoType;
    data['documentType'] = documentType;
    data['tags'] = tags;
    data['visibility'] = visibility;
    data['createdAt'] = createdAt;
    data['createdByName'] = createdByName;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    return data;
  }
}

class BoardId {
  String? id;
  String? name;
  String? status;
  String? createdAt;
  String? createdByName;
  String? createdBy;
  int? v;

  BoardId({
    this.id,
    this.name,
    this.status,
    this.createdAt,
    this.createdByName,
    this.createdBy,
    this.v
  });

  BoardId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdByName = json['createdByName'];
    createdBy = json['createdBy'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdByName'] = createdByName;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    return data;
  }
}

class ClassId {
  String? id;
  String? boardId;
  String? status;
  String? name;
  String? createdByName;
  String? createdAt;
  String? createdBy;
  int? v;
  String? colorCode;

  ClassId({
    this.id,
    this.boardId,
    this.status,
    this.name,
    this.createdByName,
    this.createdAt,
    this.createdBy,
    this.v,
    this.colorCode
  });

  ClassId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    boardId = json['boardId'];
    status = json['status'];
    name = json['name'];
    createdByName = json['createdByName'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    v = json['__v'];
    colorCode = json['colorCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['status'] = status;
    data['name'] = name;
    data['createdByName'] = createdByName;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    data['colorCode'] = colorCode;
    return data;
  }
}

class SubjectId {
  String? id;
  String? classId;
  String? name;
  String? subjectCode;
  String? colorCode;
  String? status;
  String? createdAt;
  String? createdByName;
  String? createdBy;
  int? v;
  String? courseCategoryId;

  SubjectId({
    this.id,
    this.classId,
    this.name,
    this.subjectCode,
    this.colorCode,
    this.status,
    this.createdAt,
    this.createdByName,
    this.createdBy,
    this.courseCategoryId,
    this.v,
  });

  SubjectId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    classId = json['classId'];
    name = json['name'];
    subjectCode = json['subjectCode'];
    colorCode = json['colorCode'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdByName = json['createdByName'];
    createdBy = json['createdBy'];
    v = json['__v'];
    courseCategoryId = json['courseCategoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['classId'] = classId;
    data['name'] = name;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdByName'] = createdByName;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    data['courseCategoryId'] = courseCategoryId;
    return data;
  }
}

class VersionId {
  String? id;
  String? name;
  String? status;
  String? createdAt;
  String? createdBy;
  int? v;

  VersionId({
    this.id,
    this.name,
    this.status,
    this.createdAt,
    this.createdBy,
    this.v
  });

  VersionId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    return data;
  }
}

class ContentCategory {
  String? id;
  String? name;
  String? colorCode;
  String? originalName;
  String? fileName;
  String? filePath;
  String? status;
  String? createdAt;
  String? createdBy;
  int? v;

  ContentCategory({
    this.id,
    this.name,
    this.colorCode,
    this.originalName,
    this.fileName,
    this.filePath,
    this.status,
    this.createdAt,
    this.createdBy,
    this.v
  });

  ContentCategory.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    colorCode = json['colorCode'];
    originalName = json['originalName'];
    fileName = json['fileName'];
    filePath = json['filePath'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['colorCode'] = colorCode;
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    data['filePath'] = filePath;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    return data;
  }
}
