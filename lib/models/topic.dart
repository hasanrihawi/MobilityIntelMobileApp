class Topic {
  final String referenceId;
  final String name;
  final int newTopicsCount;
  Topic({this.referenceId, this.name, this.newTopicsCount});

  static fromMap(Map<String, dynamic> map) => Topic(
      referenceId: map['referenceId'],
      name: map['name'],
      newTopicsCount: map['newTopicsCount']);

  static List<Topic> listFromJson(dynamic str) =>
      List<Topic>.from(str.map((x) => fromMap(x)));
}
