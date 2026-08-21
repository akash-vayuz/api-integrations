
import 'package:json_annotation/json_annotation.dart';


part 'review.g.dart';

@JsonSerializable()
class Review {
  final int rating;
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;

  const Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(
    Map<String, dynamic> json,
  ) => _$ReviewFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReviewToJson(this);
}
