class SearchCriteria {
  final int skip;
  final int take;
  final String userReferenceId;
  final String postDescription;
  final List<String> brandNames;
  final List<String> categoryNames;
  final List<AttributeCriteria> attributeCriteria;
  final String editionName;
  final List<String> topicName;
  String referenceId;

  SearchCriteria(
      {this.skip,
      this.take,
      this.userReferenceId,
      this.postDescription,
      this.topicName,
      this.brandNames,
      this.categoryNames,
      this.editionName,
      this.attributeCriteria});

  Map<String, dynamic> toJson() => {
        'skip': skip,
        'take': take,
        'userReferenceId': userReferenceId,
        'postDescription': postDescription,
        'topicName': topicName,
        'brandNames': brandNames,
        'categoryNames': categoryNames,
        'editionName': editionName,
        'referenceId': referenceId,
        'attributeCriteria': AttributeCriteria.listToJson(attributeCriteria),
      };
}

class AttributeCriteria {
  final String attributeKey;
  final List<String> attributeValues;
  AttributeCriteria({this.attributeKey, this.attributeValues});

  Map<String, dynamic> toJson() => {
        'attributeKey': attributeKey,
        'attributeValues': attributeValues,
      };

  static dynamic listToJson(List<AttributeCriteria> str) {
    if (str == null) return null;
    return List<dynamic>.from(str.map((x) => x.toJson()));
  }
}
