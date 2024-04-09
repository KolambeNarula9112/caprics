class Branch {
  Branch({
    this.name,
    this.logo,
    required this.id,
    required this.isCapricsOffered,
    this.erpModules,
  });

  String? name, logo, branchId, category, type, shortNickName;
  late final String id;
  late final bool isCapricsOffered;
  List<String>? erpModules;

  Branch.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    logo = json['logo'] ;
    branchId = json['branchId'];
    category = json['category'];
    type = json['type'];
    shortNickName = json['shortNickName'];
    id = json['_id'];
    isCapricsOffered = json['isCapricsOffer'];
    if(json['erpModules'] != null) {
      erpModules = List<String>.from(json['erpModules'].map((e) => e)).toList();
    } else {
      erpModules = [];
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['logo'] = logo;
    data['_id'] = id;
    data['branchId'] = branchId;
    data['category'] = category;
    data['type'] = type;
    data['shortNickName'] = shortNickName;
    data['erpModules'] = erpModules;
    data['isCapricsOffer'] = isCapricsOffered;
    return data;
  }
}
