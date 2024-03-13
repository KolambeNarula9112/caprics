class DashboardContentModel {
  Thumbnail? thumbnail;
  Thumbnail? document;
  String? id;
  BoardId? boardId;
  ClassId? classId;
  SubjectId? subjectId;
  VersionId? versionId;
  String? title;
  String? description;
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
    this.boardId,
    this.classId,
    this.subjectId,
    this.versionId,
    this.title,
    this.description,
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
        ? Thumbnail.fromJson(json['thumbnail'])
        : null;
    document = json['document'] != null
        ? Thumbnail.fromJson(json['document'])
        : null;
    id = json['_id'];
    boardId =
    json['boardId'] != null ? BoardId.fromJson(json['boardId']) : null;
    classId =
    json['classId'] != null ? ClassId.fromJson(json['classId']) : null;
    subjectId = json['subjectId'] != null
        ? SubjectId.fromJson(json['subjectId'])
        : null;
    versionId = json['versionId'] != null
        ? VersionId.fromJson(json['versionId'])
        : null;
    title = json['title'];
    description = json['description'];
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
    if (boardId != null) {
      data['boardId'] = boardId!.toJson();
    }
    if (classId != null) {
      data['classId'] = classId!.toJson();
    }
    if (subjectId != null) {
      data['subjectId'] = subjectId!.toJson();
    }
    if (versionId != null) {
      data['versionId'] = versionId!.toJson();
    }
    data['title'] = title;
    data['description'] = description;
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

class Thumbnail {
  String? originalName;
  String? fileName;
  String? filePath;

  Thumbnail({this.originalName, this.fileName, this.filePath});

  Thumbnail.fromJson(Map<String, dynamic> json) {
    originalName = json['originalName'];
    fileName = json['fileName'];
    filePath = json['filePath'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    data['filePath'] = filePath;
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
