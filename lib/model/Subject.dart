class SubjectModel {
  String name;
  String year;

  String session;
  String collage_id;



  SubjectModel({
    required this.name,
    required this.year,

    required this.session,
    required this.collage_id,


  });

  SubjectModel.fromJson(Map<String, dynamic>? json)
      : name = json?["name"] ?? '',
        year = json?["year"] ?? '',

        session=json?['session']??'',

        collage_id = json?['collage_id'] ?? '';




}