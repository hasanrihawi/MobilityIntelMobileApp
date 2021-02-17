class UserForAdd {
  final String code;
  final String externalReferenceId;
  final String fullName;
  final String userName;
  final String email;

  UserForAdd({
    this.code,
    this.externalReferenceId,
    this.fullName,
    this.userName,
    this.email,
  });

  Map<String, dynamic> toJson() => {
        'code': code,
        'externalReferenceId': externalReferenceId,
        'fullName': fullName,
        'userName': userName,
        'email': email,
      };

  @override
  String toString() {
    return this.fullName;
  }
}
