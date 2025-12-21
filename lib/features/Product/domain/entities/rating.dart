class Rating {
  final double? rate;
  final int? count;

  const Rating({required this.rate, required this.count});

  factory Rating.fromMap(Map<String, dynamic> data) {
    return Rating(
      rate: (data['rate'] as num?)?.toDouble() ?? 0.0,
      count: (data['count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {'rate': rate, 'count': count};
  }
}
