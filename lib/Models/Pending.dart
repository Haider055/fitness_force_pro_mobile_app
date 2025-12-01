class Pending {
  String? id;
  String? subscriberId;
  String? studentId;
  String? name;
  String? fatherName;
  String? imageUrl;
  String? date;
  String? totalAmount;
  String? pendingAmount;
  String? regarding;
  String? recieveDate;
  String? takenBy;
  String? status;
  String? note;

  Pending({
    this.id,
    this.subscriberId,
    this.studentId,
    this.name,
    this.fatherName,
    this.imageUrl,
    this.date,
    this.totalAmount,
    this.pendingAmount,
    this.regarding,
    this.recieveDate,
    this.takenBy,
    this.status,
    this.note,
  });

  factory Pending.fromJson(Map<String, dynamic> json) {
    return Pending(
      id: json['id'] ?? '',
      subscriberId: json['subscriber_id'] ?? '',
      studentId: json['student_id'] ?? '',
      name: json['name'] ?? '',
      fatherName: json['father_name'] ?? '',
      imageUrl: json['image_url'] ?? '',
      date: json['date'] ?? '',
      totalAmount: json['total_amount'] ?? '',
      pendingAmount: json['pending_amount'] ?? '',
      regarding: json['regarding'] ?? '',
      recieveDate: json['recieve_date'] ?? '',
      takenBy: json['takenBy'] ?? '',
      status: json['status'] ?? '',
      note: json['note'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subscriber_id': subscriberId,
      'student_id': studentId,
      'name': name,
      'father_name': fatherName,
      'image_url': imageUrl,
      'date': date,
      'total_amount': totalAmount,
      'pending_amount': pendingAmount,
      'regarding': regarding,
      'recieve_date': recieveDate,
      'takenBy': takenBy,
      'status': status,
      'note': note,
    };
  }
}
