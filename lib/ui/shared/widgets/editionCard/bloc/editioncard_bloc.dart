import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'editioncard_event.dart';
part 'editioncard_state.dart';

class EditioncardBloc extends Bloc<EditioncardEvent, EditioncardState> {
  EditioncardBloc() : super(EditioncardInitial());

  @override
  Stream<EditioncardState> mapEventToState(
    EditioncardEvent event,
  ) async* {
    if (event is AddToWatchList) {
      yield AddingToWatchList();

      try {
        var result =
            await new RestApiService().addToWatchList(event.editionReferenceId);

        yield AddedToWatchList();
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    } else if (event is RemoveFromWatchList) {
      yield RevmoingToWatchList();

      try {
        var result = await new RestApiService()
            .removeFromWatchList(event.editionReferenceId);

        yield RemovedToWatchList();
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    }
  }
}
