import 'package:MobilityIntelMobileApp/models/attribute.dart';

class EditionForReturn {
  final String referenceId;
  final String name;
  final String productName;
  final String brandName;
  final String categoryName;
  final List<AttributeKeyValue> attributes;
  final double currentAverage;
  final double ratio;
  EditionForReturn(
      {this.referenceId,
      this.name,
      this.productName,
      this.brandName,
      this.categoryName,
      this.attributes,
      this.currentAverage,
      this.ratio});

  double get ratioValue {
    return double.parse(((ratio / 100) * currentAverage).toStringAsFixed(2));
  }

  static fromMap(Map<String, dynamic> map) => EditionForReturn(
        referenceId: map['referenceId'],
        name: map['name'],
        productName: map['productName'],
        brandName: map['brandName'],
        categoryName: map['categoryName'],
        attributes: AttributeKeyValue.listFromJson(map['attributes']),
        currentAverage: map['currentAverage'] as double,
        ratio: map['ratio'] as double,
      );
}
