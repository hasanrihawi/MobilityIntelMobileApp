class PublicKeyResponse {
  final int keyId;
  final String appId;
  final String userId;
  final String publicKey;

  PublicKeyResponse({this.keyId, this.appId, this.userId, this.publicKey});

  static fromMap(Map<String, dynamic> map) => PublicKeyResponse(
        keyId: map['keyId'],
        appId: map['appId'],
        userId: map['userId'],
        publicKey: map['publicKey'],
      );

  Map<String, dynamic> toJson() => {
        'keyId': keyId,
        'appId': appId,
        'userId': userId,
        'publicKey': publicKey
      };
}
