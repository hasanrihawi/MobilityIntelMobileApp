import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/initial_tags/model/option.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';
import 'initial_tags_bloc_public.dart';

class InitialTagsBloc extends Bloc<InitialTagsEvent, InitialTagsState> {
  InitialTagsBloc(InitialTagsState initialState) : super(initialState) {
    InitialTagsLoadOptions event = InitialTagsLoadOptions();
    this.add(event);
  }
  final logger = Logger("CompleteRegistrationBloc");
  @override
  Stream<InitialTagsState> mapEventToState(InitialTagsEvent event) async* {
    if (event is InitialTagsLoadOptions) {
      yield InitialTagsLoading();

      try {
        var brands = await RestApiService().getBrands();
        var categories = await RestApiService().getCategories();

        var brandList = brands.result.map((e) => Option(name: e.name)).toList();
        var categoryList =
            categories.result.map((e) => Option(name: e.name)).toList();

        yield InitialTagsOptionsLoaded(brandList, categoryList);
      } on Exception catch (ex) {
        yield InitialTagsError(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }

    if (event is InitialTagsSubmit) {
      yield InitialTagsLoading();

      try {
        RestApiService().initialTags(event.tags);
        yield InitialTagsSubmited();
      } on Exception catch (ex) {
        yield InitialTagsError("An error has been occurred, please try again");
        logger.severe(ex);
      }
    }
  }
}
