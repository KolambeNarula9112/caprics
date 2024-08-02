import 'package:caprics/models/flashcard_and_ebook_category_model.dart';

class AssignedEbooks {
  final String id, branchId;
  final Bundle bundle;
  AssignedEbooks({required this.bundle, required this.id, required this.branchId});

  factory AssignedEbooks.fromJson(Map<String, dynamic> json){
    return AssignedEbooks(
      id: json['_id'] ?? '',
      branchId: json['branch'],
      bundle: json.containsKey('bundle') && json['bundle'] != null
          ? Bundle.fromJson(json['bundle'])
          : Bundle.fromJson({})
    );
  }

}

class Bundle {
  final String id, name, description;
  final List<Ebook> ebooks;
  final List<EbookSeries> ebookSeries;

  Bundle({
    required this.id,
    required this.name,
    required this.description,
    required this.ebooks,
    required this.ebookSeries,
  });

  factory Bundle.fromJson(Map<String, dynamic> json) {
    return Bundle(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        description: json['description'] ?? '',
        ebooks: json.containsKey('eBook') && json['eBook'] != null
            ? List.from(json['eBook']).map((e) => Ebook.fromJson(e)).toList()
            : [],
        ebookSeries: json.containsKey('eBookSeries') && json['eBookSeries'] != null
        ? List.from(json['eBookSeries']).map((e) => EbookSeries.fromJson(e)).toList()
        : [],
    );
  }
}

class Ebook {
  Ebook({
    required this.id,
    required this.title,
    required this.description,
    required this.coverImage,
    required this.author,
    required this.categoryId,
    required this.addToSeries,
    required this.ageRangeId,
    required this.accessibility,
    required this.includeInAcademic,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.tags,
    required this.includeQuiz,
    required this.status,
    required this.questions,
    required this.addedBy,
    required this.updatedBy,
    required this.badges,
    required this.addedAt,
    required this.updatedAt,
    required this.v,
    required this.audioUrl,
    required this.ebookUrl,
    required this.bundleId,
  });

  String id;
  String title;
  String description;
  String coverImage;
  List<String> author;
  FlashcardAndEbookCategoryModel? categoryId;
  bool addToSeries;
  AgeRangeId ageRangeId;
  List<String> accessibility;
  bool includeInAcademic;
  String boardId;
  ClassId? classId;
  SubjectId? subjectId;
  List<String> tags;
  bool includeQuiz;
  String status;
  List<String> questions;
  String addedBy;
  String updatedBy;
  List<Badge> badges;
  DateTime? addedAt;
  DateTime? updatedAt;
  int v;
  String audioUrl;
  String ebookUrl;
  String bundleId;

  factory Ebook.fromJson(Map<String, dynamic> json){
    return Ebook(
      id: json["_id"] ?? "",
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      coverImage: json["coverImage"] ?? "",
      author: json["author"] == null ? [] : List<String>.from(json["author"]!.map((x) => x)),
      categoryId: json["categoryId"] == null ? null : FlashcardAndEbookCategoryModel.fromJSON(json["categoryId"]),
      addToSeries: json["addToSeries"] ?? false,
      ageRangeId: json.containsKey('ageRangeId') && json['ageRangeId'] != null? AgeRangeId.fromJson(json['ageRangeId']): AgeRangeId.fromJson({}),
      accessibility: json["accessibility"] == null ? [] : List<String>.from(json["accessibility"]!.map((x) => x)),
      includeInAcademic: json["includeInAcademic"] ?? false,
      boardId: json["boardId"] ?? "",
      classId: json["classId"] == null ? null : ClassId.fromJson(json["classId"]),
      subjectId: json["subjectId"] == null ? null : SubjectId.fromJson(json["subjectId"]),
      tags: json["tags"] == null ? [] : List<String>.from(json["tags"]!.map((x) => x)),
      includeQuiz: json["includeQuiz"] ?? false,
      status: json["status"] ?? "",
      questions: json["questions"] == null ? [] : List<String>.from(json["questions"]!.map((x) => x)),
      addedBy: json["addedBy"] ?? "",
      updatedBy: json["updatedBy"] ?? "",
      badges: json["badges"] == null ? [] : List<Badge>.from(json["badges"]!.map((x) => Badge.fromJson(x))),
      addedAt: DateTime.tryParse(json["addedAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      v: json["__v"] ?? 0,
      audioUrl: json["audioUrl"] ?? "",
      ebookUrl: json["ebookUrl"] ?? "",
      bundleId: json["bundleId"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['coverImage'] = coverImage;
    data['author'] = author;
    // data['id'] = categoryId;
    data['addToSeries'] = addToSeries;
    data['ageRangeId'] = ageRangeId.toJson();
    data['accessibility'] = accessibility;
    data['includeInAcademic'] = includeInAcademic;
    data['boardId'] = boardId;
    data['classId'] = classId?.toJson();
    data['subjectId'] = subjectId?.toJson();
    data['tags'] = tags;
    data['includeQuiz'] = includeQuiz;
    data['status'] = status;
    data['questions'] = questions;
    data['ebookUrl'] = ebookUrl;
    data['audioUrl'] = audioUrl;
    return data;
  }

}

class AgeRangeId {
  AgeRangeId({
    required this.id,
    required this.title,
    required this.gt,
    required this.lt,
    required this.status,
    required this.addedBy,
    required this.updatedBy,
    required this.addedAt,
    required this.updatedAt,
    required this.v,
  });

  final String id;
  final String title;
  final int gt;
  final int lt;
  final String status;
  final String addedBy;
  final String updatedBy;
  final DateTime? addedAt;
  final DateTime? updatedAt;
  final int v;

  factory AgeRangeId.fromJson(Map<String, dynamic> json){
    return AgeRangeId(
      id: json["_id"] ?? "",
      title: json["title"] ?? "",
      gt: json["gt"] ?? 0,
      lt: json["lt"] ?? 0,
      status: json["status"] ?? "",
      addedBy: json["addedBy"] ?? "",
      updatedBy: json["updatedBy"] ?? "",
      addedAt: DateTime.tryParse(json["addedAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      v: json["__v"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data["_id"] = id;
    data["title"] = title;
    data["gt"] = gt;
    data["lt"] = lt;
    data["status"] = status;
    data["addedBy"] = addedBy;
    data["updatedBy"] = updatedBy;
    data["addedAt"] = addedAt.toString();
    data["updatedAt"] = updatedAt.toString();
    data["__v"] = v;
    return data;
  }

}


class EbookSeries {
  final String id, name, description, thumbnailUrl;
  final List books;
  
  EbookSeries({
    required this.id,
    required this.name,
    required this.description,
    required this.thumbnailUrl,
    required this.books
  });
  
  factory EbookSeries.fromJson(Map<String, dynamic> json) {
    return EbookSeries(
        id: json['_id'],
        name: json['name'],
        description: json['description'],
        thumbnailUrl: 'thumbnailUrl',
        books: json.containsKey('books') && json['books'] != null
            ? json['books']
            : [],
    );
  }
}

class Badge {
  Badge({
    required this.name,
    required this.pts,
    required this.photo,
    required this.id,
  });

  final String name;
  final int pts;
  final String photo;
  final String id;

  factory Badge.fromJson(Map<String, dynamic> json){
    return Badge(
      name: json["name"] ?? "",
      pts: json["pts"] ?? 0,
      photo: json["photo"] ?? "",
      id: json["_id"] ?? "",
    );
  }

  Map<String, dynamic> toJson () {
    Map<String, dynamic> data = {};
    data["name"] = name;
    data["pts"] = pts;
    data["photo"] = photo;
    data["_id"] = id;
    return data;
  }

}


class ClassId {
  ClassId({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;

  factory ClassId.fromJson(Map<String, dynamic> json){
    return ClassId(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
    );
  }

  Map<String, dynamic> toJson () {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['name'] = name;
    return data;
  }

}

class SubjectId {
  SubjectId({
    required this.id,
    required this.name,
    required this.subjectCode,
    required this.colorCode,
  });

  final String id;
  final String name;
  final String subjectCode;
  final String colorCode;

  factory SubjectId.fromJson(Map<String, dynamic> json){
    return SubjectId(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      subjectCode: json["subjectCode"] ?? "",
      colorCode: json["colorCode"] ?? "",
    );
  }

  Map<String, dynamic> toJson () {
    Map<String, dynamic> data = {};
    data["_id"] = id;
    data["name"] = name;
    data["subjectCode"] = subjectCode;
    data["colorCode"] = colorCode;
    return data;
  }

}
