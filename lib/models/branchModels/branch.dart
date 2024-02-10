class Branch {
  Branch({
    required this.name,
    required this.logo,
    required this.id,
  });
  late final String name;
  late final String logo;
  late final String id;

  Branch.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    logo = json['logo'] ?? 'logo';
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['logo'] = logo;
    data['_id'] = id;
    return data;
  }
}
