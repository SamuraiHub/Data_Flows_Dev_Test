import 'package:data_flows_dev_test/features/home/data/model/next_appointment_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_data_model.g.dart';

// Model class for User Data

@JsonSerializable()
class UserDataModel {
  final NextAppointment nextAppointment;
  final double credit;
  final int points;
  final int package_count;

  UserDataModel({
    required this.nextAppointment,
    required this.credit,
    required this.points,
    required this.package_count,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) => _$UserDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataModelToJson(this);
}