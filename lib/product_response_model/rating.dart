import 'package:i_store/features/Product/domain/entities/rating.dart';

class RatingResponseModel {
  double? rate;
  int? count;

  RatingResponseModel({this.rate, this.count});

  factory RatingResponseModel.fromJson(Map<String, dynamic> json) =>
      RatingResponseModel(
        rate: (json['rate'] as num?)?.toDouble(),
        count: json['count'] as int?,
      );

  Map<String, dynamic> toJson() => {'rate': rate, 'count': count};

  Rating? toEntity() {
    return Rating(rate: rate, count: count);
  }
}
