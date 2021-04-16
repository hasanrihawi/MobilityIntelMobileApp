// import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/ButtonCard.dart';
// import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
// import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/Homescreen.dart';
// import 'package:flutter/material.dart';

// class LoginScreen extends StatefulWidget {
//   LoginScreen({Key key}) : super(key: key);

//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
 
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: ListView.builder(
//           itemCount: chatmodels.length,
//           itemBuilder: (contex, index) => InkWell(
//                 onTap: () {
//                   sourceChat = chatmodels.removeAt(index);
//                   Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                           builder: (builder) => Homescreen(
//                                 chatmodels: chatmodels,
//                                 sourchat: sourceChat,
//                               )));
//                 },
//                 child: ButtonCard(
//                   name: chatmodels[index].name,
//                   icon: Icons.person,
//                 ),
//               )),
//     );
//   }
// }
