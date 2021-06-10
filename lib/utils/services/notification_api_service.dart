// We do call the rest API to get, store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data

import 'package:MobilityIntelMobileApp/constants/notificationApi_path.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:dio/dio.dart';
import 'interceptors_wrapper.dart';

class NotificationApiService {
  final _dio = Dio();

  NotificationApiService() {
    _dio.options.baseUrl = NotificationApiPath.notificationApi_base_Url;
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
  }

  Future registerDevice(UserDeviceInfoForAdd userDeviceInfo) async {
    return await _dio.post(NotificationApiPath.register,
        data: userDeviceInfo.toJson());
  }
}
