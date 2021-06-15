import 'dart:async';
import 'dart:io';

import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/contactForm.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'contact_us_event.dart';
part 'contact_us_state.dart';

class ContactUsBloc extends Bloc<ContactUsEvent, ContactUsState> {
  ContactForm model = new ContactForm();

  ContactUsBloc() : super(ContactUsInitial(new ContactForm())) {
    LoadContactUsEvent event = LoadContactUsEvent();
    this.add(event);
  }

  @override
  Stream<ContactUsState> mapEventToState(
    ContactUsEvent event,
  ) async* {
    ///Save contactForm information
    if (event is SaveContactUsEvent) {
      yield ContactUsSaving(model);

      try {
        await new RestApiService().sendContactForm(event.payload);
        yield ContactUsSuccess(model);
      } on Exception catch (ex) {
        yield ContactUsError(
            "An error has been occurred, please try again", model);
      }
    }


    ///Load contactForm info from backend
    else if (event is LoadContactUsEvent) {
      yield ContactUsLoading(model);

      try {
        var contactForm = new ContactForm();
        model = contactForm;

        yield ContactUsLoaded(contactForm);
      } on Exception catch (ex) {
        // yield AccountInfoError(
        //     "An error has been occurred, please try again", model);
      }
    }
  }
}
