import 'dart:async';
import 'dart:developer';

import 'package:MobilityIntelMobileApp/models/postReportRequest.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/service/networking_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'post_card_event.dart';
part 'post_card_state.dart';

class PostCardBloc extends Bloc<PostCardEvent, PostCardState> {
  PostCardBloc() : super(PostCardInitial());

  @override
  Stream<PostCardState> mapEventToState(
    PostCardEvent event,
  ) async* {
    try {
      if (event is LikePostCardEvent) {
        yield PostCardLoading(event.referenceId);
        RestApiService().likePost(event.referenceId);
        yield PostCardLiked(event.referenceId);
      } else if (event is UnlikePostCardEvent) {
        yield PostCardLoading(event.referenceId);
        RestApiService().unlikePost(event.referenceId);
        yield PostCardUnliked(event.referenceId);
      } else if (event is DeletePostCardEvent) {
        yield PostCardDeleting(event.referenceId);
        await RestApiService().deletePost(event.referenceId);
        yield PostCardDeleted(event.referenceId);
      } else if (event is ReportPostCardEvent) {
        yield PostCardLoading(event.referenceId);
        yield PostCardReporting(event.referenceId);
        await NetworkingService().postPostReport(new PostReportRequest(
            referenceId: event.referenceId, reportType: event.reportType));
        yield PostCardReported(event.referenceId);
      }
    } catch (e) {
      yield PostCardError();
    }
  }
}
