class Section{
  late final String sectionName;

  Section({
    required this.sectionName
  });

  Section.fromJson(Map<String, dynamic> json) {
    sectionName = json['sectionName'];
  }
}