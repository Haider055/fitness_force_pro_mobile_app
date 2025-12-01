import 'package:hive/hive.dart';
part 'Member.g.dart';

@HiveType(typeId: 1)
class Member extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String subscriberId;

  @HiveField(2)
  String name;

  @HiveField(3)
  String fatherName;

  @HiveField(4)
  String imageUrl;

  @HiveField(5)
  String phone;

  @HiveField(6)
  String cnic;

  @HiveField(7)
  String age;

  @HiveField(8)
  String weight;

  @HiveField(9)
  String chestSize;

  @HiveField(10)
  String bellySize;

  @HiveField(11)
  String waistSize;

  @HiveField(12)
  String armSize;

  @HiveField(13)
  String package;

  @HiveField(14)
  String purpose;

  @HiveField(15)
  String fee;

  @HiveField(16)
  String admissionFee;

  @HiveField(17)
  String total;

  @HiveField(18)
  String dueFee;

  @HiveField(19)
  String joiningDate;

  @HiveField(20)
  String joinTime;

  @HiveField(21)
  String comingFeeDate;

  @HiveField(22)
  String password;

  @HiveField(23)
  String gymId;

  @HiveField(24)
  String isActive;

  Member({
    required this.id,
    required this.subscriberId,
    required this.name,
    required this.fatherName,
    required this.imageUrl,
    required this.phone,
    required this.cnic,
    required this.age,
    required this.weight,
    required this.chestSize,
    required this.bellySize,
    required this.waistSize,
    required this.armSize,
    required this.package,
    required this.purpose,
    required this.fee,
    required this.admissionFee,
    required this.total,
    required this.dueFee,
    required this.joiningDate,
    required this.joinTime,
    required this.comingFeeDate,
    required this.password,
    required this.gymId,
    required this.isActive,
  });

  factory Member.fromJson(Map<String, dynamic> json, String gymId) {
    return Member(
      id: json['id'] ?? '',
      subscriberId: json['subscriber_id'] ?? '',
      name: json['name'] ?? '',
      fatherName: json['father_name'] ?? '',
      imageUrl: json['image_url'] ?? '',
      phone: json['phone'] ?? '',
      cnic: json['cnic'] ?? '',
      age: json['age'] ?? '',
      weight: json['weight'] ?? '',
      chestSize: json['chest_size'] ?? '',
      bellySize: json['belly_size'] ?? '',
      waistSize: json['waist_size'] ?? '',
      armSize: json['arm_size'] ?? '',
      package: json['package'] ?? '',
      purpose: json['purpose'] ?? '',
      fee: json['fee'] ?? '',
      admissionFee: json['admission_fee'] ?? '',
      total: json['total'] ?? '',
      dueFee: json['due_fee'] ?? '',
      joiningDate: json['joining_date'] ?? '',
      joinTime: json['join_time'] ?? '',
      comingFeeDate: json['coming_fee_date'] ?? '',
      password: json['password'] ?? '',
      gymId: gymId,
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subscriber_id': subscriberId,
      'name': name,
      'father_name': fatherName,
      'image_url': imageUrl,
      'phone': phone,
      'cnic': cnic,
      'age': age,
      'weight': weight,
      'chest_size': chestSize,
      'belly_size': bellySize,
      'waist_size': waistSize,
      'arm_size': armSize,
      'package': package,
      'purpose': purpose,
      'fee': fee,
      'admission_fee': admissionFee,
      'total': total,
      'due_fee': dueFee,
      'joining_date': joiningDate,
      'join_time': joinTime,
      'coming_fee_date': comingFeeDate,
      'password': password,
      'gymId': gymId,
      'isActive': isActive
    };
  }
}
