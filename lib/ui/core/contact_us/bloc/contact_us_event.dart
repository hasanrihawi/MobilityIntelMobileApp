part of 'contact_us_bloc.dart';

abstract class ContactUsEvent extends Equatable {
  const ContactUsEvent();

  @override
  List<Object> get props => [];
}

class SaveContactUsEvent extends ContactUsEvent {
  final ContactForm payload;

  SaveContactUsEvent(this.payload);
}

class UploadImageContactUsEvent extends ContactUsEvent {
  final File file;

  UploadImageContactUsEvent(this.file);
}

class LoadContactUsEvent extends ContactUsEvent {}

//class ContactUsOpenedEvent extends ContactUsEvent {}
