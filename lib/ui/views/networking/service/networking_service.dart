// We do call the rest API to get, store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:developer';
import 'dart:io';
import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/postReportRequest.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/utils/services/interceptors_wrapper.dart';
import 'package:dio/dio.dart';

class NetworkingService {
  final _dio = Dio();

  NetworkingService() {
    _dio.options.baseUrl = ApiPath.base_Url;
    //_dio.options.connectTimeout = 5000; //5s
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
  }

  Future<List<UserBrief>> getMentionNames(String name) async {
    var url = ApiPath.usersAsMention + '/' + name;
    final response = await _dio.get(url);

    List<UserBrief> result = [];
    if (response.statusCode == HttpStatus.ok) {
      result = UserBrief.listFromJson(response.data);
    }
    return result;
    // return List<UserBrief>.from(response.data);
    // return UsersForMention.listFromJson(response.data);
  }

  Future<List<UserBrief>> getUserFollowers() async {
    var url = ApiPath.usersAsMention;
    final response = await _dio.get(url);

    List<UserBrief> result = [];
    if (response.statusCode == HttpStatus.ok) {
      result = UserBrief.listFromJson(response.data);
    }
    return result;
  }

  Future<List<String>> getHashtagNames(String name) async {
    final response =
        await _dio.get(ApiPath.productsAsHashtag + '?tagName=$name');
    return List<String>.from(response.data);
    // return UsersForMention.listFromJson(response.data);
  }

  Future postPostReport(PostReportRequest postInfo) async {
    return await _dio.post(ApiPath.reportPost, data: postInfo.toJson());
  }
}
