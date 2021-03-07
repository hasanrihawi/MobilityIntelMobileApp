import 'dart:convert';

class UserTopics {
  final String referenceId;
  final String name;
  final int newTopicsCount;

  UserTopics({this.referenceId, this.name, this.newTopicsCount});

  static fromJson(Map<String, dynamic> map) => UserTopics(
      referenceId: map['referenceId'],
      name: map['name'],
      newTopicsCount: map['newTopicsCount']);

  static List<UserTopics> listFromJson(dynamic str) =>
      List<UserTopics>.from(json.decode(str).map((x) => fromJson(x)));

  @override
  String toString() {
    return this.name;
  }
}
