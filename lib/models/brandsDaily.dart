import 'dart:convert';

class BrandsDaily {
  final String brandReferenceId;
  final String brandName;
  final double ratio;

  BrandsDaily({this.brandReferenceId, this.brandName, this.ratio});

  static fromJson(Map<String, dynamic> map) => BrandsDaily(
      brandReferenceId: map['brandReferenceId'],
      brandName: map['brandName'],
      ratio: map['ratio']);

  static List<BrandsDaily> listFromJson(dynamic str) =>
      List<BrandsDaily>.from(json.decode(str).map((x) => fromJson(x)));

  @override
  String toString() {
    return this.brandName;
  }
}
