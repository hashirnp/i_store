import 'dart:convert';

import 'package:equatable/equatable.dart';

class RatingResponse extends Equatable {
  final double? rate;
  final int? count;

  const RatingResponse({this.rate, this.count});

  factory RatingResponse.fromMap(Map<String, dynamic> data) => RatingResponse(
    rate: (data['rate'] as num?)?.toDouble(),
    count: data['count'] as int?,
  );

  Map<String, dynamic> toMap() => {'rate': rate, 'count': count};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [RatingResponse].
  factory RatingResponse.fromJson(String data) {
    return RatingResponse.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [RatingResponse] to a JSON string.
  String toJson() => json.encode(toMap());

  RatingResponse copyWith({double? rate, int? count}) {
    return RatingResponse(rate: rate ?? this.rate, count: count ?? this.count);
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [rate, count];
}
