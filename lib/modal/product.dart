
import 'package:api_integrations/modal/dimensions.dart';
import 'package:api_integrations/modal/product_meta.dart';
import 'package:api_integrations/modal/review.dart';
import 'package:json_annotation/json_annotation.dart';


part 'product.g.dart';

@JsonSerializable()
class Product {
  final int? id;
  final String title;
  final String description;
  final String category;
  final double price;

  @JsonKey(defaultValue: 0)
  final double discountPercentage;

  @JsonKey(defaultValue: 0)
  final double rating;

  @JsonKey(defaultValue: 0)
  final int stock;
  
  @JsonKey(defaultValue: <String>[])
  final List<String> tags;
  final String? brand;

  @JsonKey(defaultValue: '')
  final String sku;

  @JsonKey(defaultValue: 0)
  final double weight;
  final Dimensions? dimensions;

  @JsonKey(defaultValue: '')
  final String warrantyInformation;

  @JsonKey(defaultValue: '')
  final String shippingInformation;

  @JsonKey(defaultValue: '')
  final String availabilityStatus;

  @JsonKey(defaultValue: <Review>[])
  final List<Review> reviews;

  @JsonKey(defaultValue: '')
  final String returnPolicy;

  @JsonKey(defaultValue: 1)
  final int minimumOrderQuantity;
  final ProductMeta? meta;

   @JsonKey(defaultValue: <String>[])
  final List<String> images;
  final String thumbnail;

  const Product({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    
    required this.tags,
    this.brand,
    required this.sku,
    required this.weight,
    this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    this.meta,
    required this.images,
    required this.thumbnail,
  });

  factory Product.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ProductToJson(this);
}
