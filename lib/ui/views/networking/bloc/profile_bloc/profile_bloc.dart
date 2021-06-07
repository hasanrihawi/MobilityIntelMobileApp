import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/post.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileInitial());

  @override
  Stream<ProfileState> mapEventToState(
    ProfileEvent event,
  ) async* {
    if (event is ProfileLoadScreenDataEvent) {
      yield ProfileLoading();

      try {
        if (event.userId == null) {
          var myUserInfo = await UserService().getUser();
          var globalPosts = await new RestApiService().getGlobalPosts(
              SearchCriteria(
                  take: 100, skip: 0, userReferenceId: myUserInfo.referenceId));
          var userSocialSummury = await RestApiService().getUserSocialSummury();

          List<UserBrief> blockUsers = await RestApiService().getBlockUsers();
          var currentUser = await UserService().getUser();
          yield ProfileLoadingFinished(globalPosts, userSocialSummury, true,
              blockUsers, currentUser.referenceId);
        } else {
          var globalPosts = await new RestApiService().getGlobalPosts(
              SearchCriteria(
                  take: 100, skip: 0, userReferenceId: event.userId));
          var userSocialSummury = await RestApiService()
              .getOtherUserSocialSummury(event.userId, false);
          var myUserInfo = await UserService().getUser();

          bool isSelfProfile = true;
          if (myUserInfo.referenceId != event.userId) isSelfProfile = false;

          List<UserBrief> blockUsers = List.empty();
          if (isSelfProfile) {
            blockUsers = await RestApiService().getBlockUsers();
          }
          var currentUser = await UserService().getUser();

          yield ProfileLoadingFinished(globalPosts, userSocialSummury,
              isSelfProfile, blockUsers, currentUser.referenceId);
        }
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    } else if (event is FollowUserDataEvent) {
      try {
        await RestApiService().followUser(event.userId);
        // yield FollowingUserFinished();
      } catch (e) {
        yield Error(ErrorConstants.defaultError);
      }
    } else if (event is UnfollowUserDataEvent) {
      try {
        await RestApiService().unfollowUser(event.userId);
        // yield FollowingUserFinished();
      } catch (e) {
        yield Error(ErrorConstants.defaultError);
      }
    } else if (event is BlockUserDataEvent) {
      try {
        // yield UserBlocked();
        await RestApiService().blockUser(event.userId);
      } catch (e) {
        yield Error(ErrorConstants.defaultError);
      }
    } else if (event is UnblockUserDataEvent) {
      try {
        // yield UserUnblocked();
        await RestApiService().unblockUser(event.userId);
      } catch (e) {
        yield Error(ErrorConstants.defaultError);
      }
    }
  }
}
