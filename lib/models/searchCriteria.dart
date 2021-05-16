class SearchCriteria {
  final int skip;
  final int take;
  final String userReferenceId;
  final String postDescription;
  final List<String> brandNames;
  final List<String> categoryNames;
  final String editionName;

  String referenceId;
  SearchCriteria(
      {this.skip,
      this.take,
      this.userReferenceId,
      this.postDescription,
      this.topicName,
      this.brandNames,
      this.categoryNames,
      this.editionName});
  final List<String> topicName;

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
      };
}
