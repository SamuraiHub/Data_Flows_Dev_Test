// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDataModel _$UserDataModelFromJson(Map<String, dynamic> json) =>
    UserDataModel(
      nextAppointment: NextAppointment.fromJson(
        json['nextAppointment'] as Map<String, dynamic>,
      ),
      credit: (json['credit'] as num).toDouble(),
      points: (json['points'] as num).toInt(),
      package_count: (json['package_count'] as num).toInt(),
    );

Map<String, dynamic> _$UserDataModelToJson(UserDataModel instance) =>
    <String, dynamic>{
      'nextAppointment': instance.nextAppointment,
      'credit': instance.credit,
      'points': instance.points,
      'package_count': instance.package_count,
    };
