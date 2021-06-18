import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';

part 'watch_list_event.dart';
part 'watch_list_state.dart';

class WatchListBloc extends Bloc<WatchListEvent, WatchListState> {
  WatchListBloc() : super(WatchListInitial());
  final logger = Logger("WatchListBloc");
  @override
  Stream<WatchListState> mapEventToState(
    WatchListEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield WatchListLoading();

      try {
        var result = await new RestApiService().getWatchList();
        if (result != null &&
            result.result != null &&
            result.result.length > 0) {
          yield WatchListLoadingFinished(result.result[0].editions);
        } else
          yield WatchListLoadingFinished(<EditionForReturn>[]);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
        return;
      }
    }
  }
}
