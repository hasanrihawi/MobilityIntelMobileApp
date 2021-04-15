import 'dart:convert';

class UserBrief {
  final String referenceId;
  final String businessName;
  final String fullName;
  final String userName;
  final String imageUrl;

  UserBrief(
      {this.referenceId,
      this.businessName,
      this.fullName,
      this.userName,
      this.imageUrl});

  static fromMap(Map<String, dynamic> map) => UserBrief(
      referenceId: map['referenceId'],
      businessName: map['businessName'],
      fullName: map['fullName'],
      userName: map['userName'],
      imageUrl: map['imageUrl']);

  static List<UserBrief> listFromJson(dynamic str) =>
      List<UserBrief>.from(str.map((x) => fromMap(x)));

  @override
  String toString() {
    return this.fullName;
  }
}
