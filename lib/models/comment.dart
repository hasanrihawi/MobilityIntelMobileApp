import 'package:MobilityIntelMobileApp/models/user.dart';

class Comment {
  final String referenceId;
  final DateTime createdDate;
  final User user;
  final String description;
  Comment({this.referenceId, this.createdDate, this.user, this.description});

  static fromMap(Map<String, dynamic> map) => Comment(
      referenceId: map['referenceId'],
      createdDate: DateTime.parse(map['createdDate']),
      user: map['user'] == null ? null : User.fromMap(map['user']),
      description: map['description']);

  static List<Comment> listFromJson(dynamic str) =>
      List<Comment>.from(str.map((x) => fromMap(x)));
}
