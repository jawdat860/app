class fileModel {
  dynamic name;
  String major;
  dynamic number;
  dynamic url;
  dynamic year;

  fileModel({
    required this.name,
    required this.major,
    required this.number,
    required this.url,
    required this.year,
  });

  fileModel.formJson(Map<String, dynamic>? json)
      : name = json!["name"],
        major = json["major"],
        number = json['number'],
        url = json['url'],
        year = json['year'];
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "major": major,
      'number': number,
      'url': url,
      'year': year,
    };
  }
}
