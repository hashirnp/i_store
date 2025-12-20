class Rating {
  final double? rate;
  final int? count;

  const Rating({this.rate, this.count});

  static Rating? fromMap(Map<String, dynamic> data) {
    return Rating(rate: data['rate'] as double?, count: data['count'] as int?);
  }

  Map<String, dynamic> toMap() {
    return {'rate': rate!, 'count': count!};
  }
}
