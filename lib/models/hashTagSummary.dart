class HashTagSummary {
  final String referenceId;
  final String name;
  final int interestedCount;
  final String productReferenceId;
  final double minPrice;
  final double maxPrice;
  final int editionCount;

  HashTagSummary(
      {this.referenceId,
      this.name,
      this.interestedCount,
      this.productReferenceId,
      this.minPrice,
      this.maxPrice,
      this.editionCount});

  static fromMap(Map<String, dynamic> map) => HashTagSummary(
      referenceId: map['referenceId'],
      name: map['name'],
      interestedCount: map['interestedCount'] as int,
      productReferenceId: map['productReferenceId'],
      minPrice: map['minPrice'] as double,
      maxPrice: map['maxPrice'] as double,
      editionCount: map['editionCount'] as int);
}
