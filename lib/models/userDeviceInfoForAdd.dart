class UserDeviceInfoForAdd {
  final String key;
  final String platform;
  final String userId;
  final String userName;

  UserDeviceInfoForAdd({
    this.key,
    this.platform,
    this.userId,
    this.userName,
  });

  Map<String, dynamic> toJson() => {
        'key': key,
        'platform': platform,
        'userId': userId,
        'userName': userName,
      };
}
