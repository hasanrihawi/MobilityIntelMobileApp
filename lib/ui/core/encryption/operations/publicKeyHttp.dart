// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:io';

import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/encryption/operations/publicKeyModel.dart';
import 'package:MobilityIntelMobileApp/utils/services/interceptors_wrapper.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:dio/dio.dart';

class PublicKeyHttp {
  final _dio = Dio();

  PublicKeyHttp() {
    _dio.options.baseUrl = ApiPath.publicKeyService_Url;
    //_dio.options.connectTimeout = 5000; //5s
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
  }

  Future<PublicKeyResponse> getPublicKey(String userId) async {
    var url = ApiPath.get_publicKey;
    url = url.replaceAll("{appId}", "83c5f95c-5555-4210-9486-0f63a9b9f76a");
    url = url.replaceAll("{userId}", userId);
    final response = await _dio.post(url);

    PublicKeyResponse result = new PublicKeyResponse();
    if (response.statusCode == HttpStatus.ok) {
      result = PublicKeyResponse.fromMap(response.data);
    }

    return result;
  }

  Future<void> postPublicKey(String publicKey) async {
    var userService = new UserService();
    var currentUser = await userService.getUser();
    var url = ApiPath.post_publicKey;
    var publicKeyRequest = new PublicKeyResponse(
        appId: "83c5f95c-5555-4210-9486-0f63a9b9f76a", publicKey: publicKey);
    final response = await _dio.post(url, data: publicKeyRequest.toJson());
    // PublicKeyResponse result = new PublicKeyResponse();
    // if (response.statusCode == HttpStatus.ok) {
    //   result = PublicKeyResponse.fromMap(response.data);
    // }
    //  return result;
  }
}
