class Branch {
  Branch({
    required this.name,
    required this.logo,
    required this.id,
    required this.isCapricsOffered,
    required this.erpModules,
  });

  late final String name, logo, id;
  late final bool isCapricsOffered;
  late final List<String> erpModules;

  Branch.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    logo = json['logo'] ?? 'logo';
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
    data['erpModules'] = erpModules;
    data['isCapricsOffer'] = isCapricsOffered;
    return data;
  }
}
