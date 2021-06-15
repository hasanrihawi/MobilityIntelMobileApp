// We do call the rest API to get, store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data

import 'dart:io';
import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/WatchListForReturn.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/comment.dart';
import 'package:MobilityIntelMobileApp/models/contactForm.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/utils/services/dio_retry/retry_interceptor.dart';
import 'package:dio/dio.dart';
import 'dio_retry/options.dart';
import 'interceptors_wrapper.dart';
import 'dart:developer';

class RestApiService {
  final _dio = Dio();

  RestApiService() {
    _dio.options.baseUrl = ApiPath.base_Url;
    //_dio.options.connectTimeout = 5000; //5s
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
    _dio.interceptors.add(RetryInterceptor(
        options: const RetryOptions(
          retries: 3, // Number of retries before a failure
          retryInterval:
              const Duration(seconds: 1), // Interval between each retry
        ),
        dio: _dio));
  }

  Future<ResponseResult<Brand>> getBrands() async {
    final response = await _dio.get(ApiPath.brands);

    return _convertToModel<Brand>(response, Brand.fromMap);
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

  Future<Business> getBusinessByName(String name) async {
    try {
      final response = await _dio.get(ApiPath.businessByName + name);

      if (response.statusCode == HttpStatus.ok) {
        return Business.fromMap(response.data);
      } else if (response.statusCode == HttpStatus.badRequest)
        throw new Exception("BadRequest");
      else if (response.statusCode == HttpStatus.notFound)
        return null;
      else
        throw new Exception();
    } on DioError catch (e) {
      if (e.response.statusCode == HttpStatus.notFound) return null;
    } on Exception catch (e) {
      throw e;
    }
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

  Future<PostForReturn> addPost(PostForAdd postForAdd) async {
    final response = await _dio.put(ApiPath.posts, data: postForAdd.toJson());
    PostForReturn result;

    if (response.statusCode == HttpStatus.ok) {
      result = PostForReturn.fromMap(response.data);
    }

    return result;
  }

  Future<Comment> addComment(CommentForAdd commentForAdd) async {
    final response =
        await _dio.put(ApiPath.comments, data: commentForAdd.toJson());
    Comment result;

    if (response.statusCode == HttpStatus.ok) {
      result = Comment.fromMap(response.data);
    }

    return result;
  }

  Future<AttachmentForAdd> addAttachment(AttachmentForAdd attachment) async {
    FormData formData = FormData.fromMap({
      "File": await MultipartFile.fromFile(attachment.url),
      "Thumb": await MultipartFile.fromFile(attachment.thumbUrl),
    });

    final response = await _dio.post(ApiPath.resources, data: formData);
    AttachmentForAdd result;

    if (response.statusCode == HttpStatus.ok) {
      result = AttachmentForAdd.fromMap(response.data);
    }

    return result;
  }

  Future initialProfile(InitialProfile model) async {
    return await _dio.post(ApiPath.profile, data: model.toJson());
  }

  Future updateProfile(Profile model) async {
    return await _dio.put(ApiPath.profile, data: model.toJson());
  }

  Future sendContactForm(ContactForm model) async {
    log(model.toJson().toString());
    // return await _dio.post(ApiPath.post_contact, data: model.toJson());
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

  Future<UserSocialSummary> getUserSocialSummury() async {
    final response = await _dio.get(ApiPath.socialSummary);
    UserSocialSummary result;
    if (response.statusCode == HttpStatus.ok) {
      result = UserSocialSummary.fromMap(response.data);
    }
    return result;
  }

  Future<UserSocialSummary> getOtherUserSocialSummury(
      String userReferenceId) async {
    final response = await _dio.get(ApiPath.otherUserSocialSummary
        .replaceFirst("{referenceId}", userReferenceId));
    UserSocialSummary result;
    if (response.statusCode == HttpStatus.ok) {
      result = UserSocialSummary.fromMap(response.data);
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

  Future<ResponseResult<EditionForReturn>> getEditions(
      SearchCriteria searchCriteria) async {
    final response =
        await _dio.post(ApiPath.editions, data: searchCriteria.toJson());

    return _convertToModel<EditionForReturn>(
        response, EditionForReturn.fromMap);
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

  Future likePost(String postId) async {
    return await _dio
        .post(ApiPath.likePost.replaceFirst("{postReferenceId}", postId));
  }

  Future unlikePost(String postId) async {
    return await _dio
        .delete(ApiPath.likePost.replaceFirst("{postReferenceId}", postId));
  }

  Future deletePost(String postId) async {
    return await _dio
        .delete(ApiPath.post_delete.replaceFirst("{referenceId}", postId));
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

  Future followUser(String userId) async {
    return await _dio
        .post(ApiPath.userFollowing.replaceFirst("{referenceId}", userId));
  }

  Future unfollowUser(String userId) async {
    return await _dio
        .delete(ApiPath.userFollowing.replaceFirst("{referenceId}", userId));
  }

  Future followHashTag(String hashTag) async {
    return await _dio
        .put(ApiPath.userTopics, queryParameters: {'topicName': hashTag});
  }

  Future unfollowHashTag(String hashTag) async {
    var re = await _dio
        .delete(ApiPath.userTopics, queryParameters: {'topicName': hashTag});
    return re;
  }

  Future<HashTagSummary> getHashTagSummary(String hashTag) async {
    final response = await _dio
        .get(ApiPath.hashTagSummary.replaceFirst("{topicName}", hashTag));

    HashTagSummary result = HashTagSummary();
    if (response.statusCode == HttpStatus.ok) {
      result = HashTagSummary.fromMap(response.data);
    }
    return result;
  }

  Future blockUser(String userId) async {
    return await _dio
        .post(ApiPath.userBlock.replaceFirst("{referenceId}", userId));
  }

  Future unblockUser(String userId) async {
    return await _dio
        .delete(ApiPath.userBlock.replaceFirst("{referenceId}", userId));
  }

  Future getBlockUsers() async {
    final response = await _dio.get(ApiPath.userBlock);

    List<UserBrief> result = [];

    if (response.statusCode == HttpStatus.ok) {
      result = UserBrief.listFromJson(response.data);
    }
    return result;
  }

  Future addToWatchList(String editionReferenceId) async {
    return await _dio.post(ApiPath.watchList_Action
        .replaceFirst("{referenceId}", editionReferenceId));
  }

  Future removeFromWatchList(String editionReferenceId) async {
    return await _dio.delete(ApiPath.watchList_Action
        .replaceFirst("{referenceId}", editionReferenceId));
  }

  Future<ResponseResult<WatchListForReturn>> getWatchList() async {
    final response = await _dio.get(ApiPath.watchList);
    return _convertToModel<WatchListForReturn>(
        response, WatchListForReturn.fromMap);
  }

  Future<List<UserBrief>> getFollowers() async {
    final response = await _dio.get(ApiPath.followers);
    List<UserBrief> result = [];

    if (response.statusCode == HttpStatus.ok) {
      result = UserBrief.listFromJson(response.data);
    }
    return result;
  }

  Future<List<UserBrief>> getFollowing() async {
    final response = await _dio.get(ApiPath.following);
    List<UserBrief> result = [];

    if (response.statusCode == HttpStatus.ok) {
      result = UserBrief.listFromJson(response.data);
    }
    return result;
  }

  Future<List<EditionDailyForReturn>> getEditionsChart(
      String referenceId, DailyTimeFrameEnum dailyTimeFrameEnum) async {
    final response = await _dio.get(ApiPath.editions_Daily,
        options: Options(
          method: 'GET',
          responseType: ResponseType.plain,
        ),
        queryParameters: {
          'editionReferenceIds': referenceId,
          'timeFrameCriteria': dailyTimeFrameEnum.toString().split('.').last
        });

    List<EditionDailyForReturn> result = [];
    if (response.statusCode == HttpStatus.ok) {
      result = EditionDailyForReturn.listFromJson(response.data);
    }
    return result;
  }
}
