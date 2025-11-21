import 'package:json_annotation/json_annotation.dart';
part 'products_model.g.dart';
@JsonSerializable()
class ProductsModel {
  final String imageUrl;
  final String title;
  final String description;
  final double price;
  final bool discount;
  final int discount_percent;

  ProductsModel({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
    required this.discount,
    required this.discount_percent,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsModelToJson(this);
}