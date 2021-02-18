import 'package:MobilityIntelMobileApp/models/business.dart';

class User {
  final int id;
  final String referenceId;
  final String externalReferenceId;
  final String createdDate;
  final String updatedDate;
  final Business business;
  final String businessSubscriptionExpire;
  final String fullName;
  final String userName;
  final String email;
  final bool emailVerified;
  final String phoneNumber;
  final bool phoneNumberVerified;
  final String imageUrl;

  User({
    this.id,
    this.referenceId,
    this.externalReferenceId,
    this.createdDate,
    this.updatedDate,
    this.business,
    this.businessSubscriptionExpire,
    this.fullName,
    this.userName,
    this.email,
    this.emailVerified,
    this.phoneNumber,
    this.phoneNumberVerified,
    this.imageUrl,
  });

  static fromMap(Map<String, dynamic> map) => User(
      id: map['id'] as int,
      externalReferenceId: map['externalReferenceId'],
      referenceId: map['referenceId'],
      createdDate: map['createdDate'],
      updatedDate: map['updatedDate'],
      business:
          map['business'] == null ? null : Business.fromMap(map['business']),
      businessSubscriptionExpire: map['businessSubscriptionExpire'],
      fullName: map['fullName'],
      userName: map['userName'],
      email: map['email'],
      emailVerified: map['emailVerified'] as bool,
      phoneNumber: map['phoneNumber'],
      phoneNumberVerified: map['phoneNumberVerified'],
      imageUrl: map['imageUrl']);

  @override
  String toString() {
    return this.fullName;
  }
}
