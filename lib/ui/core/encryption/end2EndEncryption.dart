//Initialization
//check if you ha'operations/encrypt.dart'operations/generateKeyLocally.dart' if there is no key and store it
//register device with publickey, userId
//
//Encrypt data
//get public key by userId
//encrypt the data and return it
//
//decrypt data
//decrypt the data by private key.
//

import 'dart:typed_data';
import 'dart:convert';
import 'dart:typed_data';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:pointycastle/api.dart';
import 'package:pointycastle/asymmetric/api.dart';

import 'operations/encrypt.dart';
import 'operations/generateKeyLocally.dart';
import 'operations/privateKeyRepository.dart';
import 'operations/publicKeyRepository.dart';

class End2EndEncryption {
  static AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey> keypair;
  Future init() async {
    UserService userservice = new UserService();
    var user = await userservice.getUser(force: true);
    keypair = await getPrivatekeylocally(user.referenceId);
    if (keypair == null) {
      keypair = await generateRSAkeyPair(user.referenceId, secureRandom());
    }
    await isPublicKeyOnline(user.referenceId);

    // final public = storedKey.publicKey;
    // final private = storedKey.privateKey;

    // List<int> list = 'safwat ghannoum'.codeUnits;
    // Uint8List bytes = Uint8List.fromList(list);
    // var ee = rsaEncrypt(public, bytes);

    // var de = rsaDecrypt(private, ee);
    // String s = new String.fromCharCodes(de);
    // print(s);
  }

  Future<String> encrypt(String dataToEncrypt, String userId) async {
    List<int> list = dataToEncrypt.codeUnits;
    Uint8List bytes = Uint8List.fromList(list);
    var userpublickey = await PublicKeyRepository.getPublicKeyByUserId(userId);
    var encryptedData = rsaEncrypt(userpublickey, bytes);
    var ss = base64Encode(encryptedData);
    return ss;
  }

  Future<String> decrypt(String dataToDecrypt) async {
    var b = base64Decode(dataToDecrypt);

    List<int> list = dataToDecrypt.codeUnits;
    Uint8List bytes = Uint8List.fromList(list);

    UserService userservice = new UserService();
    var user = await userservice.getUser();

    var localPrivateKey =
        await LocalPrivateKeyRepository.getLocalPrivateKey(user.referenceId);
    var decryptedData = rsaDecrypt(localPrivateKey, b);
    return new String.fromCharCodes(decryptedData);
  }
}
