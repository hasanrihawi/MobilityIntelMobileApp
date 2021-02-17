class UserForUpdate {
  final String fullName;
  final String phoneNumber;
  final String imageUrl;

  UserForUpdate({
    this.fullName,
    this.phoneNumber,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'imageUrl': fullName,
        'userName': imageUrl,
      };

  @override
  String toString() {
    return this.fullName;
  }
}
