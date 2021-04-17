import 'package:flutter/foundation.dart';

class Profile {
  String referenceId;
  String fullName;
  String email;
  String imageUrl;

  String businessName;
  String website;
  int yearEstablish;
  String einOrVatNumber;
  BusinessFieldEnum businessField = BusinessFieldEnum.Other;
  OwnershipTypeEnum ownershipType = OwnershipTypeEnum.Other;

  String country;
  String state;
  String city;
  String zip;
  String address;

  DateTime expireDate;

  String get imageUrlFullSize {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return imageUrl.replaceFirst("profile/thump", "profile");
    } else
      return imageUrl;
  }

  Profile(
      {this.website,
      this.yearEstablish = 2020,
      this.einOrVatNumber,
      this.businessField = BusinessFieldEnum.Other,
      this.ownershipType = OwnershipTypeEnum.Other,
      this.country,
      this.state,
      this.city,
      this.zip,
      this.address,
      this.fullName,
      this.referenceId,
      this.imageUrl,
      this.email,
      this.businessName,
      this.expireDate});

  Map<String, dynamic> toJson() => {
        'referenceId': referenceId,
        'fullName': fullName,
        'email': email,
        'imageUrl': imageUrl, // no need to send ImageUrl
        'businessName': businessName,
        'website': website,
        'yearEstablish': yearEstablish,
        'businessField': describeEnum(businessField),
        'ownershipType': describeEnum(ownershipType),
        'country': country,
        'state': state,
        'city': city,
        'zip': zip,
        'address': address,

        'expireDate': expireDate.toString()
      };

  static fromMap(Map<String, dynamic> map) => Profile(
      referenceId: map['referenceId'],
      fullName: map['fullName'],
      email: map['email'],
      imageUrl: map['imageUrl'],
      businessName: map['businessName'],
      website: map['website'],
      yearEstablish: map['yearEstablish'] as int,
      businessField: findBusinessField(map['businessField']),
      ownershipType: findOwnershipType(map['ownershipType']),
      country: map['country'],
      state: map['state'],
      city: map['city'],
      zip: map['zip'],
      address: map['address'],
      expireDate: convertToDate(map['expireDate'].toString()));

  bool get isExpired {
    return this.expireDate.isBefore(DateTime.now());
  }

  static DateTime convertToDate(String str) {
    if (str == null || str == "null")
      return DateTime.now();
    else
      return DateTime.parse(str);
  }

  static BusinessFieldEnum findBusinessField(String value) {
    for (var item in BusinessFieldEnum.values) {
      final itemStr = describeEnum(item);
      if (itemStr.toLowerCase() == value.toLowerCase()) return item;
    }

    return null;
  }

  static findOwnershipType(String value) {
    for (var item in OwnershipTypeEnum.values) {
      final itemStr = describeEnum(item);
      if (itemStr.toLowerCase() == value.toLowerCase()) return item;
    }

    return null;
  }
}

enum BusinessFieldEnum {
  Other,
  Retail,
  Warehouse,
}

enum OwnershipTypeEnum {
  Other,
  SoleProprietorship,
  Partnership,
  Corporation,
}

extension OwnershipTypeEnumEnumExt on OwnershipTypeEnum {
  String get friendlyName {
    if (this == OwnershipTypeEnum.SoleProprietorship)
      return "Sole Proprietorship";
    else
      return describeEnum(this);
  }
}

extension BusinessFieldEnumEnumExt on BusinessFieldEnum {
  String get friendlyName {
    return describeEnum(this);
  }
}
