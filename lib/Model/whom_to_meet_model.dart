class WhomToMeetModel {
  int? id;
  String? ename;

  WhomToMeetModel({this.id, this.ename});

  WhomToMeetModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    ename = json['ename'];
  }
}
