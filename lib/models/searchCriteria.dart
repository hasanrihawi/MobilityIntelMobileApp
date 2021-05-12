class SearchCriteria {
  final int skip;
  final int take;
  final String userReferenceId;
  final String postDescription;
  String referenceId;
  SearchCriteria(
      {this.skip,
      this.take,
      this.userReferenceId,
      this.postDescription,
      this.topicName});
  final List<String> topicName;

  Map<String, dynamic> toJson() => {
        'skip': skip,
        'take': take,
        'userReferenceId': userReferenceId,
        'postDescription': postDescription,
        'referenceId': referenceId,
        'topicName': topicName
      };
}
