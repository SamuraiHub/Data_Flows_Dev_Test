import 'package:json_annotation/json_annotation.dart';

part 'trending_services_model.g.dart';

// Model class for Trending Services

@JsonSerializable()
class TrendingServicesModel {
  final String imageUrl;
  final String title;
  final String description;

  TrendingServicesModel({
    required this.imageUrl,
    required this.title,
    required this.description,
  });

  factory TrendingServicesModel.fromJson(Map<String, dynamic> json) =>
      _$TrendingServicesModelFromJson(json);

  Map<String, dynamic> toJson() => _$TrendingServicesModelToJson(this);
}