import 'dart:async';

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
    // TODO: implement mapEventToState
  }
}
