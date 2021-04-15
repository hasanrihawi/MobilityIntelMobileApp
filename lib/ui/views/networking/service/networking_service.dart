// We do call the rest API to get, store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:developer';
import 'dart:io';
import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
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
    log('call service for $name');

    List<UserBrief> result = [];
    if (response.statusCode == HttpStatus.ok) {
      result = UserBrief.listFromJson(response.data);
    }
    return result;
    // return List<UserBrief>.from(response.data);
    // return UsersForMention.listFromJson(response.data);
  }

  Future<List<String>> getHashtagNames(String name) async {
    final response =
        await _dio.get(ApiPath.productsAsHashtag + '?tagName=$name');
    log('call service for $name');
    return List<String>.from(response.data);
    // return UsersForMention.listFromJson(response.data);
  }

  Future<ResponseResult<Category>> getCategories() async {
    final response = await _dio.get(ApiPath.categories);

    return _convertToModel<Category>(response, Category.fromMap);
  }

  Future<Business> getBusiness() async {
    final response = await _dio.get(ApiPath.business);
    Business result;
    if (response.statusCode == HttpStatus.ok) {
      result = Business.fromMap(response.data);
    }
    return result;
  }

  Future addBusiness(Business model) async {
    return await _dio.post(ApiPath.business, data: model.toJson());
  }

  Future<User> getUser() async {
    final response = await _dio.get(ApiPath.users);
    User result;
    if (response.statusCode == HttpStatus.ok) {
      result = User.fromMap(response.data);
    }
    return result;
  }

  Future<User> addUser(UserForAdd model) async {
    final response = await _dio.post(ApiPath.users, data: model.toJson());
    User result;

    if (response.statusCode == HttpStatus.ok) {
      result = User.fromMap(response.data);
    }

    return result;
  }

  Future initialProfile(InitialProfile model) async {
    return await _dio.post(ApiPath.profile, data: model.toJson());
  }

  Future updateProfile(Profile model) async {
    return await _dio.put(ApiPath.profile, data: model.toJson());
  }

  Future<Profile> updateProfileImage(File file) async {
    String fileName = file.path.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(file.path, filename: fileName),
    });

    try {
      final response = await _dio.post(ApiPath.profileImage, data: formData);

      if (response.statusCode == HttpStatus.ok)
        return Profile.fromMap(response.data);
      else if (response.statusCode == HttpStatus.badRequest)
        throw new Exception("BadRequest");
      else
        throw new Exception();
    } catch (e) {
      throw e;
    }
  }

  Future<Profile> getProfile() async {
    final response = await _dio.get(ApiPath.profile);
    Profile result;
    if (response.statusCode == HttpStatus.ok) {
      result = Profile.fromMap(response.data);
    }
    return result;
  }

  Future resendCode() async {
    return await _dio.post(ApiPath.resendCode);
  }

  Future initialTags(List<String> model) async {
    return await _dio.post(ApiPath.userTopics, data: model);
  }

  Future updateUser(UserForUpdate model) async {
    return await _dio.put(ApiPath.users, data: model.toJson());
  }

  Future<List<BrandsDaily>> getBrandsDaily() async {
    final response = await _dio.get(
      ApiPath.brands_Daily,
      options: Options(
        method: 'GET',
        responseType: ResponseType.plain,
      ),
    );

    List<BrandsDaily> result = [];
    if (response.statusCode == HttpStatus.ok) {
      result = BrandsDaily.listFromJson(response.data);
    }
    return result;
  }

  Future<ResponseResult<PostForReturn>> getGlobalPosts(
      SearchCriteria searchCriteria) async {
    final response =
        await _dio.post(ApiPath.posts, data: searchCriteria.toJson());

    return _convertToModel<PostForReturn>(response, PostForReturn.fromMap);
  }

  Future<List<UserTopics>> getUserTopics() async {
    final response = await _dio.get(
      ApiPath.userTopics,
      options: Options(
        method: 'GET',
        responseType: ResponseType.plain,
      ),
    );

    List<UserTopics> result = [];
    if (response.statusCode == HttpStatus.ok) {
      result = UserTopics.listFromJson(response.data);
    }
    return result;
  }

  Future<bool> verifyPhoneNumber(String code) async {
    var queryParameters = {'code': code};

    var response = await _dio.put(ApiPath.verifyPhoneNumber,
        queryParameters: queryParameters);

    return response.data;
  }

  ResponseResult<T> _convertToModel<T>(
      Response<dynamic> response, Function(Map<String, dynamic>) func) {
    ResponseResult<T> finalResult = new ResponseResult<T>();

    if (response.statusCode == HttpStatus.ok) {
      finalResult.totalCount = response.data["totalCount"];

      response.data["result"].forEach((data) {
        finalResult.result.add(func(data));
      });
    }
    return finalResult;
  }
}
