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
  final double highest;
  final double lowest;
  final double open;
  final double close;
  final List<String> gradeAverage;
  bool isExistInWatchList;

  EditionForReturn(
      {this.referenceId,
      this.name,
      this.productName,
      this.brandName,
      this.categoryName,
      this.attributes,
      this.currentAverage,
      this.ratio,
      this.highest,
      this.lowest,
      this.open,
      this.close,
      this.gradeAverage,
      this.isExistInWatchList});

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
        highest: map['highest'] as double,
        lowest: map['lowest'] as double,
        open: map['open'] as double,
        close: map['close'] as double,
        gradeAverage: (map['gradeAverage'] as List<dynamic>).cast<String>(),
        isExistInWatchList: map['isExistInWatchList'] as bool,
      );

  static List<EditionForReturn> listFromJson(dynamic str) =>
      List<EditionForReturn>.from(str.map((x) => fromMap(x)));
}
