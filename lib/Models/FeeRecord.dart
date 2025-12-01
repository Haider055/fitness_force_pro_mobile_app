class FeeRecord {
  String? id;
  String? name;
  String? fatherName;
  String? amount;
  String? pending;
  String? recieveDate;
  String? month;
  String? year;
  String? recievedBy;

  FeeRecord();

  FeeRecord.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    fatherName = json['father_name'];
    amount = json['amount'];
    pending = json['remaining_amount'];
    recieveDate = json['recieve_date'];
    month = json['month'];
    year = json['year'];
    recievedBy = json['takenBy'];
  }
}
