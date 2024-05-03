class TaxanomyModel {
  TaxanomyModel({
    required this.name,
    required this.fileName,
    required this.colorCode,
    required this.id,
  });
  late String name;
  late String fileName;
  late String colorCode;
  late String id;

  TaxanomyModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'];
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
