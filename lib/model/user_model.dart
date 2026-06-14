class UserModel {
  int id;
  String name;
  String email;
  String password;
  String phone;
String apitoken;
String type;
  String specialization;
  String point;
String shouldReset;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
required this.apitoken,
    required this.type,
    required this.specialization,
    required this.point,
    required this.shouldReset,
  });

  UserModel.fromJson(Map<String, dynamic>? json)
      : name = json?["name"] ?? '',
  id=json?['id']??0,
        email = json?["email"] ?? '',
        password = json?["password"] ?? '',
        phone = json?["phone"] ?? '',
  type=json?['type']??'',
apitoken=json?['api_token']??'',
        specialization = json?['spec'] ?? '',
        point = json?['balance'] ?? '',
       shouldReset = json?['should_reset'] ?? '0';

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "password": password,
      "phone": phone,

      'spec': specialization,
      'balance': point,

    };
  }
}

class Messages {
  String message;
  String replay;
  String name;
  bool state;
  bool isFailed;
  DateTime createdAt;

  Messages({
    required this.message,
    required this.replay,
    required this.name,
    required this.state,
    required this.isFailed,
    required this.createdAt,
  });

  factory Messages.fromJson(Map<String, dynamic> json) {
    return Messages(
      message: json['message'] ?? "",
      replay: json['replay'] ?? "",
      name: json['name'] ?? "",
      state: json['state'] ?? false,
      isFailed: json['isFailed'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(
              json['createdAt'].millisecondsSinceEpoch)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'replay': replay,
      'name': name,
      'state': state,
      'isFailed': isFailed,
      'createdAt': createdAt,
    };
  }
}

class Specialization {
  String specializationName;
  List<Year> year;

  Specialization({
    required this.year,
    required this.specializationName,
  });
  Specialization.fromJson(Map<String, dynamic> json)
      : specializationName = json["specializationName"] ?? "",
        year = json["year"] != null
            ? List<Year>.from(json["year"].map((e) => Year.fromJson(e)))
            : [];

  Map<String, dynamic> toMap() {
    return {
      "specializationName": specializationName,
      'year': year.map((e) => e.toMap()).toList(),
    };
  }
}

class Year {
  String yearNumber;
  List<Season> season;

  Year({
    required this.season,
    required this.yearNumber,
  });
  Year.fromJson(Map<String, dynamic> json)
      : yearNumber = json["yearNumber"],
        season = json["season"] != null
            ? List<Season>.from(json["season"].map((e) => Season.fromJson(e)))
            : [];

  Map<String, dynamic> toMap() {
    return {
      "yearNumber": yearNumber,
      'season': season.map((e) => e.toMap()).toList(),
    };
  }
}

class Season {
  String seasonNumber;
  List<UserSubject> subject;

  Season({required this.subject, required this.seasonNumber});
  Season.fromJson(Map<String, dynamic> json)
      : seasonNumber = json["seasonNumber"],
        subject = json["subject"] != null
            ? List<UserSubject>.from(
                json["subject"].map((e) => UserSubject.fromJson(e)))
            : [];

  Map<String, dynamic> toMap() {
    return {
      'seasonNumber': seasonNumber,
      'subject': subject.map((e) => e.toMap()).toList(),
    };
  }
}

class UserSubject {
  String subjectName;
  List<SubjectType> subjectType;

  UserSubject({
    required this.subjectName,
    required this.subjectType,
  });

  UserSubject.fromJson(Map<String, dynamic> json)
      : subjectName = json["subjectName"],
        subjectType = json["subjectType"] != null
            ? List<SubjectType>.from(
                json["subjectType"].map((e) => SubjectType.fromJson(e)))
            : [];

  Map<String, dynamic> toMap() {
    return {
      "subjectName": subjectName,
      'subjectType': subjectType.map((e) => e.toMap()).toList(),
    };
  }
}

class SubjectType {
  String typeName;
  List<String> urls;

  SubjectType({required this.urls, required this.typeName});
  SubjectType.fromJson(Map<String, dynamic> json)
      : typeName = json["typeName"],
        urls = json["urls"] != null
            ? List<String>.from(json["urls"].map((e) => e))
            : [];

  Map<String, dynamic> toMap() {
    return {
      "typeName": typeName,
      'urls': urls,
    };
  }
}

class Urls {
  List<String> urls;

  Urls({
    required this.urls,
  });

  Urls.fromJson(Map<String, dynamic> json)
      : urls = json['urls'] != null ? List<String>.from(json['urls']) : [];

  Map<String, dynamic> toMap() {
    return {
      'urls': urls,
    };
  }
}
