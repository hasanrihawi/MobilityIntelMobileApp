class HashTagSummary {
  final String referenceId;
  final String name;
   int interestedCount;
  final String productReferenceId;
  final double minPrice;
  final double maxPrice;
  final int editionCount;
  bool isFollowing;

  HashTagSummary(
      {this.isFollowing,
      this.referenceId,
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
      editionCount: map['editionCount'] as int,
      isFollowing: map['isFollowing'] as bool);
}

class HashTagEdition {
  final String name;
  final double price;

  HashTagEdition({this.name, this.price});

  static fromMap(Map<String, dynamic> map) =>
      HashTagEdition(name: map['name'], price: map['CurrentAverage'] as double);
}
