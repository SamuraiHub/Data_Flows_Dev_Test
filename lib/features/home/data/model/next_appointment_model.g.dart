// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NextAppointment _$NextAppointmentFromJson(Map<String, dynamic> json) =>
    NextAppointment(
      date: json['date'] as String,
      time: json['time'] as String,
      location: json['location'] as String,
    );

Map<String, dynamic> _$NextAppointmentToJson(NextAppointment instance) =>
    <String, dynamic>{
      'date': instance.date,
      'time': instance.time,
      'location': instance.location,
    };
