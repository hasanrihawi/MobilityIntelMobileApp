class PostMentionForReturn {
  final String referenceId;
  final String name;

  PostMentionForReturn({this.referenceId, this.name});

  static fromMap(Map<String, dynamic> map) =>
      PostMentionForReturn(referenceId: map['referenceId'], name: map['name']);

  static List<PostMentionForReturn> listFromJson(dynamic str) {
    if (str == null) return [];
    return List<PostMentionForReturn>.from(str.map((x) => fromMap(x)));
  }
}
