class ContentModel {
  late final String thumbnail;
  late final String title;
  late final String contentUrl;
  late final String videoType;
  late final String description;

  ContentModel({required this.thumbnail});

  ContentModel.fromJson(Map<String, dynamic> json) {
    print("CONTENT $json");
    thumbnail = json['thumbnail']['fileName'];
    title = json['title'];
    contentUrl = json['contentUrl'];
    videoType = json['videoType'] ?? "";
    description = json['description'];
  }
}
