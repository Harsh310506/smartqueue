import 'package:hive/hive.dart';

class Appointment {
  final String id;
  final String name;
  final String serviceType;
  final DateTime date;
  final String timeSlot;
  String status; // 'Scheduled', 'In Progress', 'Completed', 'Cancelled'
  int queuePosition;

  Appointment({
    required this.id,
    required this.name,
    required this.serviceType,
    required this.date,
    required this.timeSlot,
    required this.status,
    this.queuePosition = 0,
  });

  Appointment copyWith({
    String? id,
    String? name,
    String? serviceType,
    DateTime? date,
    String? timeSlot,
    String? status,
    int? queuePosition,
  }) {
    return Appointment(
      id: id ?? this.id,
      name: name ?? this.name,
      serviceType: serviceType ?? this.serviceType,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
      status: status ?? this.status,
      queuePosition: queuePosition ?? this.queuePosition,
    );
  }
}

class AppointmentAdapter extends TypeAdapter<Appointment> {
  @override
  final int typeId = 0;

  @override
  Appointment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Appointment(
      id: fields[0] as String,
      name: fields[1] as String,
      serviceType: fields[2] as String,
      date: fields[3] as DateTime,
      timeSlot: fields[4] as String,
      status: fields[5] as String,
      queuePosition: fields[6] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Appointment obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.serviceType)
      ..writeByte(3)
      ..write(obj.date)
      ..writeByte(4)
      ..write(obj.timeSlot)
      ..writeByte(5)
      ..write(obj.status)
      ..writeByte(6)
      ..write(obj.queuePosition);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppointmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
