class PurposeOfMeetingModel {
  int? id;
  String? purposeName;

  PurposeOfMeetingModel({this.id, this.purposeName});

  PurposeOfMeetingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    purposeName = json['purpose_name'];
  }
}
