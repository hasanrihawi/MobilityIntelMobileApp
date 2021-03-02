class BrandsDailyList {
  List<BrandsDaily> items = [];

  BrandsDailyList(List<BrandsDaily> items);
  static fromMap(dynamic json) {
    final List t = json.decode(json);
    final List<BrandsDaily> items =
        t.map((item) => BrandsDaily.fromMap(item)).toList();
    return items;
  }
}

class BrandsDaily {
  final String brandReferenceId;
  final String brandName;
  final double ratio;

  BrandsDaily({this.brandReferenceId, this.brandName, this.ratio});

  static fromMap(Map<String, dynamic> map) => BrandsDaily(
      brandReferenceId: map['brandReferenceId'],
      brandName: map['brandName'],
      ratio: map['ratio']);

  @override
  String toString() {
    return this.brandName;
  }
}
