// When using REST API service in dart then we can store all the API endpoints in a separate file api_path.dart

class ApiPath {
  static const String base_Url = "https://superapi.mobilityintel.com/api";
  static const String chatService_Url = "https://eic.mobilityintel.com";
  static const String publicKeyService_Url =
      "https://publickeys.mobilityintel.com";

  static const String brands = "/brands";
  static const String usersAsMention = "/userFollowing/following";
  static const String productsAsHashtag = "/tags";
  static const String reportPost = "/postReports";
  static const String categories = "/categories";
  static const String business = "/business";
  static const String businessByName = "/business/name/";
  static const String users = "/users";
  static const String userTopics = "/UserTopics";
  static const String profile = "/users/profile";
  static const String profileImage = "/users/profile/image";
  static const String resendCode = "/users/resendCode";
  static const String verifyPhoneNumber = "/users/VerifyPhoneNumber";
  static const String brands_Daily = "/BrandsDaily";
  static const String posts = "/Posts";
  static const String comments = "/Comments";
  static const String resources = "/resources";
  static const String likePost = "/Reactions/post/{postReferenceId}/like";
  static const String socialSummary = "/socialSummary";
  static const String otherUserSocialSummary =
      "/SocialSummary/user/{referenceId}";
  static const String userFollowing =
      "/userFollowing?referenceId={referenceId}";
  static const String post_delete = "/Posts/{referenceId}";
  static const String hashTagSummary = "/Topics/summary/{topicName}";
  static const String editions = "/Editions";
  static const String editions_Daily = "/EditionsDaily";
  static const String watchList = "/WatchList";
  static const String userBlock = "/userBlock?referenceId={referenceId}";
  static const String get_publicKey = "/publickey/{appId}/{userId}";
  static const String post_publicKey = "/register";
  static const String conversationId = "/msg";
  static const String watchList_Action = "/WatchList/{referenceId}";
}
