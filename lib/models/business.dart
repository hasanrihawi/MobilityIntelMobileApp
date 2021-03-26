class Business {
  final String referenceId;
  final String name;
  final String website;
  final int yearEstablish;
  final String einOrVatNumber;
  final String businessField;
  final String ownershipType;
  final String country;
  final String state;
  final String city;
  final String zip;
  final String address;
  final String subscriptionExpire;
  final DateTime createdDate;

  Business(
      {this.createdDate,
      this.website,
      this.yearEstablish,
      this.einOrVatNumber,
      this.businessField,
      this.ownershipType,
      this.country,
      this.state,
      this.city,
      this.zip,
      this.address,
      this.subscriptionExpire,
      this.referenceId,
      this.name});

  static fromMap(Map<String, dynamic> map) => Business(
      referenceId: map['referenceId'],
      name: map['name'],
      website: map['website'],
      yearEstablish: map['yearEstablish'] as int,
      einOrVatNumber: map['einOrVatNumber'],
      businessField: map['businessField'],
      ownershipType: map['ownershipType'],
      country: map['country'],
      state: map['state'],
      city: map['city'],
      zip: map['zip'],
      address: map['address'],
      createdDate: DateTime.parse(map['createdDate']),
      subscriptionExpire: map['subscriptionExpire']);

  Map<String, dynamic> toJson() => {
        'referenceId': referenceId,
        'name': name,
        'website': website,
        'yearEstablish': yearEstablish,
        'einOrVatNumber': einOrVatNumber,
        'businessField': businessField,
        'ownershipType': ownershipType,
        'country': country,
        'state': state,
        'city': city,
        'zip': zip,
        'address': address,
        'subscriptionExpire': subscriptionExpire
      };

  @override
  String toString() {
    return this.name;
  }

  String get frindlyOwnershipType {
    if (this.ownershipType == "SoleProprietorship")
      return "Sole Proprietorship";
    else
      return this.ownershipType;
  }
}
