class AdminModel {
  String uID;

  AdminModel({
    required this.uID,
  });

  AdminModel.formJson(Map<String, dynamic>? json) : uID = json!["uID"];
  Map<String, dynamic> toMap() {
    return {
      "uID": uID,
    };
  }
}
