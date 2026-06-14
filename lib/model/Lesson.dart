class Lesson {
  String name;
  String year;
  String type;
  String session;
  String collage_id;
  String file;
  bool isbuy=false;
  int id;
  String label;


  Lesson({
    required this.name,
    required this.label,
    required this.year,
    required this.type,
    required this.session,
    required this.collage_id,
    required  this.isbuy,
    required this.file,
    required this.id


  });

  Lesson.fromJson(Map<String, dynamic>? json)
      : name = json?["name"] ?? '',
        year = json?["year"] ?? '',
type=json?["type"]??'',
  file=json?["file"]??'',
        session=json?['session']??'',
id=json?['id']??'',
        isbuy=json?['isbuy']??'',
        collage_id = json?['collage_id'] ?? '',
label=json?['label']??'';



}