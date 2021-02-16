// We do call the rest API to get, store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data

import 'dart:io';

import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/brand.dart';
import 'package:MobilityIntelMobileApp/models/category.dart';
import 'package:MobilityIntelMobileApp/models/response_result.dart';
import 'package:dio/dio.dart';

import 'interceptors_wrapper.dart';

class RestApiService {
  final _dio = Dio();

  RestApiService() {
    _dio.options.baseUrl = ApiPath.base_Url;
    _dio.options.connectTimeout = 5000; //5s
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
  }

  Future<ResponseResult<Brand>> getBrands() async {
    final response = await _dio.get(ApiPath.brands);

    return _convertToModel<Brand>(response, Brand.fromMap);
  }

  Future<ResponseResult<Category>> getCategories() async {
    final response = await _dio.get(ApiPath.categories);

    return _convertToModel<Category>(response, Category.fromMap);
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
