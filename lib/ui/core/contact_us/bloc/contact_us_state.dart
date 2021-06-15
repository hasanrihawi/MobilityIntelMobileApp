part of 'contact_us_bloc.dart';

abstract class ContactUsState extends Equatable {
  const ContactUsState(this.payload);
  final ContactForm payload;

  @override
  List<Object> get props => [];
}

class ContactUsInitial extends ContactUsState {
  ContactUsInitial(ContactForm payload) : super(payload);
}

class ContactUsLoading extends ContactUsState {
  ContactUsLoading(ContactForm payload) : super(payload);
}

class ContactUsLoaded extends ContactUsState {
  ContactUsLoaded(ContactForm payload) : super(payload);
}

class ContactUsSaving extends ContactUsState {
  ContactUsSaving(ContactForm payload) : super(payload);
}

class ContactUsSuccess extends ContactUsState {
  ContactUsSuccess(ContactForm payload) : super(payload);
}

class ContactUsFailed extends ContactUsState {
  ContactUsFailed(ContactForm payload) : super(payload);
}

class ContactUsError extends ContactUsState {
  final String errorMessage;

  ContactUsError(this.errorMessage, ContactForm payload) : super(payload);
}

///Image Upload steps
class ContactUsUploading extends ContactUsState {
  ContactUsUploading(ContactForm payload) : super(payload);
}

class ContactUsSuccessUpload extends ContactUsState {
  final String newImageUrl;
  ContactUsSuccessUpload(this.newImageUrl, ContactForm payload) : super(payload);
}

class ContactUsFailedUpload extends ContactUsState {
  ContactUsFailedUpload(ContactForm payload) : super(payload);
}
