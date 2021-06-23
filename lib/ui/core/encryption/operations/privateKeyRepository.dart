import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pointycastle/asymmetric/api.dart';

class LocalPrivateKeyRepository {
  static Future<RSAPrivateKey> getLocalPrivateKey(String userId) async {
    final storage = new FlutterSecureStorage();
    String value = await storage.read(key: userId + "prk");
    if (value == null) return null;
    var dd = json.decode(value);
    RSAPrivateKey prkjson = new RSAPrivateKey(
      BigInt.parse(dd["modulus"]),
      BigInt.parse(dd["privateExponent"]),
      BigInt.parse(dd["p"]),
      BigInt.parse(dd["q"]),
      BigInt.parse(dd["publicExponent"]),
    );
    return prkjson;
  }
}
