// import 'package:pubnub/pubnub.dart';

// class ChatRegistration {
//   static ChatRegistration _singleton = new ChatRegistration._internal("");

//   factory ChatRegistration(String userId) {
//     _singleton = new ChatRegistration._internal(userId);
//     return _singleton;
//   }
//   static PubNub pubnub;
//   ChatRegistration._internal(String userId) {
//     pubnub = PubNub(
//         defaultKeyset: Keyset(
//             subscribeKey: 'sub-c-43ef2ee4-99f1-11eb-907e-3a7b703d9d8e',
//             publishKey: 'pub-c-e29f0966-ff39-4aae-bd55-506112fc3af8',
//             uuid: UUID(userId)));
//   }
// }

// class MyClass {
//   static MyClass _singleton;

//   factory MyClass() => _singleton ??= MyClass._internal();
//   static PubNub pubnub;
//   MyClass._internal() {
//     pubnub = PubNub(
//         defaultKeyset: Keyset(
//             subscribeKey: 'sub-c-43ef2ee4-99f1-11eb-907e-3a7b703d9d8e',
//             publishKey: 'pub-c-e29f0966-ff39-4aae-bd55-506112fc3af8',
//             uuid: UUID('92ed51f4-99f3-11eb-a8b3-0242ac130003')));
//   }
// }
