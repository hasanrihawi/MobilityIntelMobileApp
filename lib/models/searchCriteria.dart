class SearchCriteria {
  final int skip;
  final int take;
  final String userReferenceId;

  SearchCriteria({this.skip, this.take, this.userReferenceId});

  Map<String, dynamic> toJson() => {
        'skip': skip,
        'take': take,
        'userReferenceId': userReferenceId,
      };
}
