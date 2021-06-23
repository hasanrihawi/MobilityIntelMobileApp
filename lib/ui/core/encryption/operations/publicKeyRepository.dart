import 'dart:convert';

import 'package:MobilityIntelMobileApp/ui/core/encryption/operations/publicKeyHttp.dart';
import 'package:pointycastle/asymmetric/api.dart';

class PublicKeyRepository {
  static Map<String, String> usersPublicKey = new Map<String, String>();

  static Future<RSAPublicKey> getPublicKeyByUserId(String userId) async {
    PublicKeyHttp http = new PublicKeyHttp();
    String userPublicKey = "";
    if (usersPublicKey[userId] != null) userPublicKey = usersPublicKey[userId];
    /////////////////////////////////////////////////////////// call online
    if (userPublicKey == "") {
      var publicKey = await http.getPublicKey(userId);
      userPublicKey = publicKey.publicKey;
    }
    var publickeyStr = json.decode(userPublicKey);
    RSAPublicKey puk = new RSAPublicKey(BigInt.parse(publickeyStr["modulus"]),
        BigInt.parse(publickeyStr["publicExponent"]));

    usersPublicKey[userId] = userPublicKey;
    return puk;
  }

  Future<void> publishPublicKey(RSAPublicKey publicKey, String userId) async {
    var pukjson = {
      "publicExponent": publicKey.publicExponent.toString(),
      "exponent": publicKey.exponent.toString(),
      "modulus": publicKey.modulus.toString()
    };
    var publicKeyStr = json.encode(pukjson);
    PublicKeyHttp http = new PublicKeyHttp();
    await http.postPublicKey(publicKeyStr);
    /////////////////////////////////////////////////////////// call api store public key
  }
}
