import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/IndividualPage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({Key key, this.chatModel, this.sourchat}) : super(key: key);
  final DocumentSnapshot chatModel;
  final ChatModel sourchat;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (contex) => IndividualPage(
                      chatModel: chatModel,
                      sourchat: chatModel,
                    )));
      },
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 30,
              child: SvgPicture.asset(
                "assets/images/person.svg",
                color: Colors.white,
                height: 36,
                width: 36,
              ),
              backgroundColor: Theme.of(context).backgroundColor,
            ),
            title: Text(
              chatModel.get("nickname"),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Row(
              children: [
                SizedBox(
                  width: 3,
                ),
                Text(
                  chatModel.get("lastMessage"),
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            trailing:
                Text(DateFormat.Hm().format(chatModel.get("time").toDate())),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 80),
            child: Divider(
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
