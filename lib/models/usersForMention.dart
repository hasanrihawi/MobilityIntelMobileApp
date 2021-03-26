import 'dart:convert';

class UsersForMention {
  final int id;
  final String fullName;
  final String userName;
  final String imageUrl;

  UsersForMention({
    this.id,
    this.fullName,
    this.userName,
    this.imageUrl,
  });

  static fromJson(Map<String, dynamic> map) => UsersForMention(
      id: map['id'] as int,
      fullName: map['fullName'],
      userName: map['userName'],
      imageUrl: map['imageUrl']);

  static List<UsersForMention> listFromJson(dynamic str) =>
      List<UsersForMention>.from(json.decode(str).map((x) => fromJson(x)));

  @override
  String toString() {
    return this.fullName;
  }
}
