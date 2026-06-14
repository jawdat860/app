class Subject {
  final String name;
  final List<String> theoreticalLectures;
  final List<String> practicalLectures;

  Subject({
    required this.name,
    required this.theoreticalLectures,
    required this.practicalLectures,
  });

  factory Subject.fromMap(Map<dynamic, dynamic> map) {
    List<String> theoreticalLectures = [];
    List<String> practicalLectures = [];

    if (map['نظري'] != null) {
      if (map['نظري'] is String) {
        theoreticalLectures = [map['نظري']];
      } else {
        theoreticalLectures = List<String>.from(map['نظري']);
      }
    }

    if (map['عملي'] != null) {
      if (map['عملي'] is String) {
        practicalLectures = [map['عملي']];
      } else {
        practicalLectures = List<String>.from(map['عملي']);
      }
    }

    return Subject(
      name: map['name'] ?? '',
      theoreticalLectures: theoreticalLectures,
      practicalLectures: practicalLectures,
    );
  }
}
