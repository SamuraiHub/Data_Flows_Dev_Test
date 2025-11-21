import 'package:json_annotation/json_annotation.dart';

part 'next_appointment_model.g.dart';


// Model class for Next Appointment

@JsonSerializable()
class NextAppointment {
  final String date;
  final String time;
  final String location;

  NextAppointment({
    required this.date,
    required this.time,
    required this.location,});

  factory NextAppointment.fromJson(Map<String, dynamic> json) => _$NextAppointmentFromJson(json);

  Map<String, dynamic> toJson() => _$NextAppointmentToJson(this);
}