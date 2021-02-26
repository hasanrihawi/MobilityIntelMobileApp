class InitialProfile {
  final String fullName;
  final String businessName;
  final String phoneNumber;

  InitialProfile({this.fullName, this.businessName, this.phoneNumber});

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'businessName': businessName,
        'phoneNumber': phoneNumber
      };
}
