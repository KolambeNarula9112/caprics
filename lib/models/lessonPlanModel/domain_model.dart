class DomainModel {
  DomainModel({
    required this.name,
    required this.fileName,
    required this.colorCode,
    required this.id,
  });
  late final String name;
  late final String fileName;
  late final String colorCode;
  late final String id;

  DomainModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'] ?? 'fileName';
    colorCode = json['colorCode'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['fileName'] = fileName;
    data['colorCode'] = colorCode;
    data['_id'] = id;
    return data;
  }
}
