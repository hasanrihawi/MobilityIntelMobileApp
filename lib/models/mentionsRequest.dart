class MentionsRequest {
  final String name;
  final String referenceId;

  MentionsRequest({this.name, this.referenceId});

  static dynamic listToJson(List<MentionsRequest> str) =>
      List<dynamic>.from(str.map((x) => x.toJson()));

  Map<String, dynamic> toJson() => {'name': name, 'referenceId': referenceId};
}
