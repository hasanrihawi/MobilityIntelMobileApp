import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/core/account_info/screens/account_info_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/complete_registration/screens/complete_registration_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/forget_password.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/initial_tags/screens/initial_tags_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/login/login.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/signup.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/verify_phone/screens/verify_phone_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/contact_us/screens/contact_us_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/main_shell/main_shell.dart';
import 'package:MobilityIntelMobileApp/ui/core/splash_screen/splashScreen.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/img-preview.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/video-preview/video-preview.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/followersScreen.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/hashTag.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/networking.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/post.dart';
import 'package:MobilityIntelMobileApp/ui/views/business_profile/screens/business_profile_screen.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/postDetails.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/profile.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/screens/productDetails.dart';
import 'package:MobilityIntelMobileApp/ui/views/watch_list/screens/watch_list_screen.dart';
import 'package:MobilityIntelMobileApp/utils/services/analytics_service.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

var rootHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return SplashScreen();
});

var shellHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return MainShell();
});

var loginHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return Login();
});

var signupHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return SignUp();
});

var forgetPasswordHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return ForgetPassword();
});

var verifyPhoneHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return VerifyPhoneScreen();
});

var completeRegistrationHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return CompleteRegistrationScreen();
});

var initialTagsHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return InitialTagsScreen();
});

var accountInfoHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return AccountInfoScreen();
});

var contactUsHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
      return ContactUsScreen();
    });

var postHandler = Handler(
  handlerFunc: (context, params) {
    final userInfo = context.settings.arguments as UserSocialSummary;

    return Post(
      userInfo: userInfo,
    );
  },
);

var postDetailsHandler = Handler(
  handlerFunc: (context, params) {
    final postForReturn = context.settings.arguments as PostForReturn;

    return PostDetailsScreen(
      postForReturn: postForReturn,
    );
  },
);

var businessProfileHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  final name = params["name"][0];
  return BusinessProfileScreen(businessName: name);
});

var imagePreviewHandler = Handler(
  handlerFunc: (context, params) {
    final post = context.settings.arguments as PostForReturn;

    return ImgPreview(
      post.referenceId,
      post.attachments == null || post.attachments.length == 0
          ? ""
          : post.attachments[0].url,
      post.attachments == null || post.attachments.length == 0
          ? ""
          : post.attachments[0].thumbUrl,
    );
  },
);

var videoPreviewHandler = Handler(
  handlerFunc: (context, params) {
    final post = context.settings.arguments as PostForReturn;

    return VideoPreview(
      videoId: post.attachments[0].url,
    );
  },
);

var networkingProfileHandler = Handler(handlerFunc: (context, params) {
  final userId = context.settings.arguments as String;

  return NetworkProfile(userId);
});

var hashTagHandler = Handler(handlerFunc: (context, params) {
  final tagName = params["tagName"][0];

  return HashTag(tagName);
});

var networkingHandler = Handler(
  handlerFunc: (context, params) {
    final post = context.settings.arguments as Networking;

    return Networking();
  },
);

var productDetailsHandler = Handler(handlerFunc: (context, params) {
  final referenceId = params["referenceId"][0];

  return ProductDetailsScreen(referenceId);
});

var watchListHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return WatchListScreen();
});

var followersScreenHandler = Handler(handlerFunc: (context, params) {
  final tab = context.settings.arguments as FollowersTab;

  return FollowersScreen(tab: tab);
});
