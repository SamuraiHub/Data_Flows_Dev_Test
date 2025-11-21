// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_services_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewServicesModel _$NewServicesModelFromJson(Map<String, dynamic> json) =>
    NewServicesModel(
      imageUrl: json['imageUrl'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$NewServicesModelToJson(NewServicesModel instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
    };
