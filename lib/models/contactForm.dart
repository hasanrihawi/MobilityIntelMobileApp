import 'package:flutter/foundation.dart';

class ContactForm {
  String fullName;
  String email;
  String reason ;
  ContactReason reason2;
  String phoneNumber;
  String subject;
  String company;
  String message;
  String sendTo;
  ContactForm(
      {
      this.reason,
      this.fullName,
      this.email,
      this.subject,
      this.company,
      this.message,
      this.phoneNumber,
      this.sendTo
      }
      );

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'email': email,
        'reason': reason2.name,
        'subject': subject,
        'company': company,
        'message': message,
        'phone': phoneNumber,
        'sendTo' : reason2.id
      };


}
class ContactReason {
final String name;
final String id;
ContactReason({this.name, this.id});

}