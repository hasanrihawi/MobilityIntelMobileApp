import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';

part 'editioncard_event.dart';
part 'editioncard_state.dart';

class EditioncardBloc extends Bloc<EditioncardEvent, EditioncardState> {
  EditioncardBloc() : super(EditioncardInitial());
  final logger = Logger("EditioncardBloc");
  @override
  Stream<EditioncardState> mapEventToState(
    EditioncardEvent event,
  ) async* {
    if (event is AddToWatchList) {
      yield AddingToWatchList();

      try {
        await new RestApiService().addToWatchList(event.editionReferenceId);

        yield AddedToWatchList();
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    } else if (event is RemoveFromWatchList) {
      yield RevmoingToWatchList();

      try {
        var result = await new RestApiService()
            .removeFromWatchList(event.editionReferenceId);

        yield RemovedToWatchList();
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }
  }
}
