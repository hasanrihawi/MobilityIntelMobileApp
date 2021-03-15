class SearchCriteria {
  final int skip;
  final int take;

  SearchCriteria({this.skip, this.take});

  Map<String, dynamic> toJson() => {
        'skip': skip,
        'take': take,
      };
}
