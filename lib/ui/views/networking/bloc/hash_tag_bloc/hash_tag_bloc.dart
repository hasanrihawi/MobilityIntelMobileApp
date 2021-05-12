import 'dart:async';
import 'dart:developer';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/hashTagSummary.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'hash_tag_event.dart';
part 'hash_tag_state.dart';

class HashTagBloc extends Bloc<HashTagEvent, HashTagState> {
  final String hashTag;

  HashTagBloc(this.hashTag) : super(HashTagInitial()) {
    HashTagLoad event = HashTagLoad(hashTag);
    this.add(event);
  }

  @override
  Stream<HashTagState> mapEventToState(
    HashTagEvent event,
  ) async* {
    List<String> topics = [hashTag.replaceAll("_", " ").replaceAll("@", "")];

    if (event is HashTagLoad) {
      try {
        yield HashTagLoading();

        var hashTagSummary =
            await RestApiService().getHashTagSummary(event.tagName);

        var globalPosts = await new RestApiService().getGlobalPosts(
            SearchCriteria(skip: 0, topicName: topics, take: 10));
        var user = await UserService().getUser();

        yield HashTagSummaryLoaded(
            hashTagSummary, globalPosts, user.referenceId);
      } catch (e) {
        log(e.toString());
        yield HashTagError(ErrorConstants.defaultError);
      }
    } else if (event is LoadMoreDataEvent) {
      yield LoadMoreDataLoading();

      try {
        var globalPosts = await new RestApiService().getGlobalPosts(
            SearchCriteria(
                skip: event.skip, topicName: topics, take: event.take));
        yield LoadMoreDataFinished(globalPosts);
      } on Exception catch (ex) {
        yield HashTagError(ErrorConstants.defaultError);
        return;
      }
    } else if (event is FollowHashTag) {
      try {
        await RestApiService().followHashTag(event.tagName);
        yield FollowingHashTag();
      } on Exception catch (ex) {
        yield HashTagError(ErrorConstants.defaultError);
        return;
      }
    } else if (event is UnfollowHashTag) {
      try {
        await RestApiService().unfollowHashTag(event.tagName);
        yield UnfollowingHashTag();
      } on Exception catch (ex) {
        yield HashTagError(ErrorConstants.defaultError);
        return;
      }
    }
  }
}
