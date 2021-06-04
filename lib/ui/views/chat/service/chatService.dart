// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:developer';
import 'dart:io';
import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageRequest.dart';
import 'package:MobilityIntelMobileApp/models/postReportRequest.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/utils/services/interceptors_wrapper.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatService {
  final _dio = Dio();
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  ChatService() {
    _dio.options.baseUrl = ApiPath.chatService_Url;
    //_dio.options.connectTimeout = 5000; //5s
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
  }

  Future<String> getConversationId() async {
    final SharedPreferences prefs = await _prefs;
    var localConversationId = prefs.getString("conversationId");
    if (localConversationId != null) return localConversationId;
    var url = ApiPath.conversationId;
    final response = await _dio.get(url);

    String result = "";
    if (response.statusCode == HttpStatus.ok) {
      result = response.data["conversationId"];
    }
    prefs.setString("conversationId", result);
    return result;
  }

  Future<dynamic> sendMessage(ChatMessageRequest message) async {
    final SharedPreferences prefs = await _prefs;
    message.setConversationId(prefs.getString("conversationId"));
    return await _dio.post(ApiPath.conversationId, data: message.toJson());
  }
}
