import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/IndividualPage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({Key key, this.contact}) : super(key: key);
  final ChatModel contact;

  @override
  Widget build(BuildContext context) {
    if (contact.id == null) {
      return Container();
    } else
      return ListTile(
        onTap: () async {
          Navigator.pop(context);
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (contex) => IndividualPage(
                        sourchat: contact,
                      )));
        },
        leading: Container(
          width: 50,
          height: 50,
          child: GestureDetector(
            child: CachedNetworkImage(
              imageUrl: contact.icon ?? "",
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              placeholder: (context, url) => CircularProgressIndicator(),
              errorWidget: (context, url, error) => CircleAvatar(
                foregroundColor: Theme.of(context).textSelectionColor,
                backgroundColor: Theme.of(context).accentColor.withOpacity(0.4),
                child: Text(
                  contact.name[0],
                  style: TextStyle(fontSize: 25),
                ),
              ),
            ),
            onTap: () async {
              Navigator.pop(context);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (contex) => IndividualPage(
                            sourchat: contact,
                          )));
            },
          ),
        ),
        title: Text(
          contact?.name,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          contact.businessName == null ? "" : contact.businessName,
          style: TextStyle(
            fontSize: 13,
          ),
        ),
      );
  }
}
