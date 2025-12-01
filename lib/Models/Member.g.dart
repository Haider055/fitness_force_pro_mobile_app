// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Member.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MemberAdapter extends TypeAdapter<Member> {
  @override
  final int typeId = 1;

  @override
  Member read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Member(
      id: fields[0] as String,
      subscriberId: fields[1] as String,
      name: fields[2] as String,
      fatherName: fields[3] as String,
      imageUrl: fields[4] as String,
      phone: fields[5] as String,
      cnic: fields[6] as String,
      age: fields[7] as String,
      weight: fields[8] as String,
      chestSize: fields[9] as String,
      bellySize: fields[10] as String,
      waistSize: fields[11] as String,
      armSize: fields[12] as String,
      package: fields[13] as String,
      purpose: fields[14] as String,
      fee: fields[15] as String,
      admissionFee: fields[16] as String,
      total: fields[17] as String,
      dueFee: fields[18] as String,
      joiningDate: fields[19] as String,
      joinTime: fields[20] as String,
      comingFeeDate: fields[21] as String,
      password: fields[22] as String,
      gymId: fields[23] as String,
      isActive: fields[24] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Member obj) {
    writer
      ..writeByte(25)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.subscriberId)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.fatherName)
      ..writeByte(4)
      ..write(obj.imageUrl)
      ..writeByte(5)
      ..write(obj.phone)
      ..writeByte(6)
      ..write(obj.cnic)
      ..writeByte(7)
      ..write(obj.age)
      ..writeByte(8)
      ..write(obj.weight)
      ..writeByte(9)
      ..write(obj.chestSize)
      ..writeByte(10)
      ..write(obj.bellySize)
      ..writeByte(11)
      ..write(obj.waistSize)
      ..writeByte(12)
      ..write(obj.armSize)
      ..writeByte(13)
      ..write(obj.package)
      ..writeByte(14)
      ..write(obj.purpose)
      ..writeByte(15)
      ..write(obj.fee)
      ..writeByte(16)
      ..write(obj.admissionFee)
      ..writeByte(17)
      ..write(obj.total)
      ..writeByte(18)
      ..write(obj.dueFee)
      ..writeByte(19)
      ..write(obj.joiningDate)
      ..writeByte(20)
      ..write(obj.joinTime)
      ..writeByte(21)
      ..write(obj.comingFeeDate)
      ..writeByte(22)
      ..write(obj.password)
      ..writeByte(23)
      ..write(obj.gymId)
      ..writeByte(24)
      ..write(obj.isActive);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MemberAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
