import 'package:json_annotation/json_annotation.dart';

part 'new_services_model.g.dart';

// Model class for New Services

@JsonSerializable()
class NewServicesModel {
  final String imageUrl;
  final String title;
  final String description;
  final double price;

  NewServicesModel({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
  });

  factory NewServicesModel.fromJson(Map<String, dynamic> json) =>
      _$NewServicesModelFromJson(json);

  Map<String, dynamic> toJson() => _$NewServicesModelToJson(this);

}