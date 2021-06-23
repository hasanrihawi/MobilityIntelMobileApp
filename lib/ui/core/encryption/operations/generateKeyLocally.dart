import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:MobilityIntelMobileApp/ui/core/encryption/operations/publicKeyRepository.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:pointycastle/api.dart';
import 'package:pointycastle/export.dart';
import 'package:pointycastle/pointycastle.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

// import '../test/key_generators_tests.dart';
// import 'fixed_secure_random.dart';
// import 'helpers.dart';
Future<AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey>> getPrivatekeylocally(
    String userId) async {
  final storage = new FlutterSecureStorage();
  //await storage.delete(key: userId + "prk");
  String value = await storage.read(key: userId + "prk");
  if (value != null) {
    var prkstr = await storage.read(key: userId + "prk");
    var dd = json.decode(prkstr);
    RSAPrivateKey prkjson = new RSAPrivateKey(
      BigInt.parse(dd["modulus"]),
      BigInt.parse(dd["privateExponent"]),
      BigInt.parse(dd["p"]),
      BigInt.parse(dd["q"]),
      BigInt.parse(dd["publicExponent"]),
    );

    RSAPublicKey puk = new RSAPublicKey(
        BigInt.parse(dd["modulus"]), BigInt.parse(dd["publicExponent"]));

    return AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey>(puk, prkjson);
  } else
    return null;
}

Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

Future<void> isPublicKeyOnline(String userId) async {
  final storage = new FlutterSecureStorage();
  SharedPreferences perf = await _prefs;
  var isPublicKeyOnline = perf.getString(userId + "isPublicKeyOnline");
  if (isPublicKeyOnline == "true")
    return;
  else {
    var publicKey = await storage.read(key: userId + "prk");
    PublicKeyRepository repo = new PublicKeyRepository();
    var publickeyStr = json.decode(publicKey);
    RSAPublicKey puk = new RSAPublicKey(BigInt.parse(publickeyStr["modulus"]),
        BigInt.parse(publickeyStr["publicExponent"]));
    await repo.publishPublicKey(puk, userId);
  }
}

Future<AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey>> generateRSAkeyPair(
    String userId, SecureRandom secureRandom,
    {int bitLength = 2048}) async {
  // Create storage

  final storage = new FlutterSecureStorage();
  // storage.delete(key: "prk");
  // storage.delete(key: "puk");

  // Create an RSA key generator and initialize it
  final keyGen = RSAKeyGenerator()
    ..init(ParametersWithRandom(
        RSAKeyGeneratorParameters(BigInt.parse('65537'), bitLength, 64),
        secureRandom));

  // Use the generator

  final pair = keyGen.generateKeyPair();

  // Cast the generated key pair into the RSA key types

  final myPublic = pair.publicKey as RSAPublicKey;
  final myPrivate = pair.privateKey as RSAPrivateKey;
  var prkjson = {
    "d": myPrivate.d.toString(),
    "p": myPrivate.p.toString(),
    "q": myPrivate.q.toString(),
    "publicExponent": myPrivate.publicExponent.toString(),
    "privateExponent": myPrivate.privateExponent.toString(),
    "exponent": myPrivate.exponent.toString(),
    "modulus": myPrivate.modulus.toString(),
    "n": myPrivate.n.toString(),
  };
  await storage.write(key: userId + "prk", value: json.encode(prkjson));
  // await storage.write(key: userId + "puk", value: json.encode(myPublic));
  PublicKeyRepository repo = new PublicKeyRepository();
  UserService userservice = new UserService();
  var userInfo = await userservice.getUser();
  await repo.publishPublicKey(myPublic, userInfo.referenceId);
  SharedPreferences perf = await _prefs;
  perf.setString(userId + "isPublicKeyOnline", "true");
  return AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey>(
      myPublic as RSAPublicKey, myPrivate);
}

SecureRandom secureRandom() {
  final secureRandom = FortunaRandom();

  final seedSource = Random.secure();
  final seeds = <int>[];
  for (int i = 0; i < 32; i++) {
    seeds.add(seedSource.nextInt(255));
  }
  secureRandom.seed(KeyParameter(Uint8List.fromList(seeds)));

  return secureRandom;
}
