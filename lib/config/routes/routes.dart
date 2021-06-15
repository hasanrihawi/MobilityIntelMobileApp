import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

import 'routes_handler.dart';

class Routes {
  static String root = "/";
  static String shell = "/auth/shell";

  static String login = "/auth/login";
  static String signup = "/auth/signup";
  static String forgetPassword = "/auth/forget_password";
  static String verifyPhone = "/auth/verifyPhone";
  static String completeRegistration = "/auth/completeRegistration";
  static String initialTags = "/auth/initialTags";
  static String accountInfo = "/accountInfo";
  static String contactUs = "/contactUs";
  static String post = "/post";
  static String postDetails = "/postDetails";
  static String businessProfile = "/businessProfile/:name";
  static String imagePreview = "/imagePreview";
  static String videoPreview = "/videoPreview";
  static String networkingProfile = "/networkingProfile";
  static String hashTag = "/hashTag/:tagName";
  static String networking = "/networking";
  static String followers = "/networking/followers";
  static String productDetails = "/pricing/productDetails/:referenceId";
  static String watchList = "/watchList";

  static void configureRoutes(FluroRouter router) {
    router.notFoundHandler = Handler(
        handlerFunc: (BuildContext context, Map<String, List<String>> params) {
      print("ROUTE WAS NOT FOUND !!!");
      return;
    });

    router.define(root, handler: rootHandler);
    router.define(shell, handler: shellHandler);

    router.define(login,
        handler: loginHandler, transitionType: TransitionType.fadeIn);

    router.define(signup, handler: signupHandler);
    router.define(forgetPassword, handler: forgetPasswordHandler);
    router.define(completeRegistration, handler: completeRegistrationHandler);
    router.define(verifyPhone, handler: verifyPhoneHandler);
    router.define(initialTags, handler: initialTagsHandler);
    router.define(accountInfo, handler: accountInfoHandler);
    router.define(contactUs, handler: contactUsHandler);
    router.define(post, handler: postHandler);
    router.define(postDetails, handler: postDetailsHandler);
    router.define(businessProfile, handler: businessProfileHandler);
    router.define(imagePreview, handler: imagePreviewHandler);
    router.define(videoPreview, handler: videoPreviewHandler);
    router.define(networkingProfile, handler: networkingProfileHandler);
    router.define(hashTag, handler: hashTagHandler);
    router.define(networking, handler: networkingHandler);
    router.define(productDetails, handler: productDetailsHandler);
    router.define(watchList, handler: watchListHandler);
    router.define(followers, handler: followersScreenHandler);
  }
}
