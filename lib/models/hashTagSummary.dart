import 'editionForReturn.dart';

class HashTagSummary {
  final String referenceId;
  final String name;
  int interestedCount;
  final String productReferenceId;
  final double minPrice;
  final double maxPrice;
  final int editionCount;
  bool isFollowing;
  final List<EditionForReturn> editions;

  HashTagSummary(
      {this.isFollowing,
      this.referenceId,
      this.name,
      this.interestedCount,
      this.productReferenceId,
      this.minPrice,
      this.maxPrice,
      this.editionCount,
      this.editions});

  static fromMap(Map<String, dynamic> map) => HashTagSummary(
      referenceId: map['referenceId'],
      name: map['name'],
      interestedCount: map['interestedCount'] as int,
      productReferenceId: map['productReferenceId'],
      minPrice: map['minPrice'] as double,
      maxPrice: map['maxPrice'] as double,
      editionCount: map['editionCount'] as int,
      isFollowing: map['isFollowing'] as bool,
      editions: mapEdition(map));

  static List<EditionForReturn> mapEdition(Map<String, dynamic> map) {
    if (map['editions'] != null) {
      final editions = map['editions'];
      return List<EditionForReturn>.from(
          editions.map((x) => EditionForReturn.fromMap(x)));
    } else
      return <EditionForReturn>[];
  }
}
