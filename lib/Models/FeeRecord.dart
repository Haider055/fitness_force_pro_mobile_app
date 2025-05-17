class FeeRecord {
  String? id;
  String? name;
  String? fatherName;
  String? amount;
  String? recieveDate;
  String? month;
  String? year;

  FeeRecord({this.id,this.name,this.fatherName,this.amount,this.recieveDate,this.month,this.year});

  FeeRecord.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    fatherName = json['father_name'];
    amount = json['amount'];
    recieveDate = json['recieve_date'];
    month = json['month'];
    year = json['year'];
  }
}
