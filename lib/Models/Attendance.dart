class Attendance {
  String? id;
  String? month;
  String? year;
  String? date;

  Attendance();

  Attendance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    month = json['month'];
    year = json['year'];
    date = json['date'];
  }
}
