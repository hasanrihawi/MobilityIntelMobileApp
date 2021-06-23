import 'dart:developer';

import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/chatListItem.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/IndividualPage.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/chatUsers_bloc/chatUsers_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class CustomCard extends StatefulWidget {
  const CustomCard({Key key, this.chatModel}) : super(key: key);
  final ChatListItem chatModel;
  @override
  _CustomCardState createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  ChatModel sourchat;
  ChatUsersBloc bloc;

  @override
  void initState() {
    sourchat = new ChatModel();
    bloc = new ChatUsersBloc();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var event = GetUserInfo(widget.chatModel.id);
    bloc.add(event);
    return BlocProvider<ChatUsersBloc>(
        create: (context) => bloc,
        child: BlocConsumer<ChatUsersBloc, ChatUsersState>(
            listener: (context, state) {
              if (state is UserInfoArrived) {
                sourchat = new ChatModel(
                    id: state.users.user.referenceId,
                    name: state.users.user.fullName,
                    icon: state.users.user.imageUrl,
                    businessName: state.users.user.businessName ?? "");
              }
            },
            builder: (context, state) => _buildPage(context, state)));
  }

  _buildPage(BuildContext context, ChatUsersState state) {
    if (state is! UserInfoArrived) {
      return Shimmer.fromColors(
        baseColor: Theme.of(context).canvasColor,
        highlightColor: Theme.of(context).canvasColor.withOpacity(0.3),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(left: 30.0),
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).canvasColor,
                ),
              ),
            ],
          ),
        ),
      );
    } else if (state is UserInfoArrived) {
      sourchat = new ChatModel(
          id: state.users.user.referenceId,
          name: state.users.user.fullName,
          icon: state.users.user.imageUrl,
          businessName: state.users.user.businessName ?? "");

      return InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (contex) => IndividualPage(
                        sourchat: sourchat,
                      )));
        },
        child: Column(
          children: [
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                child: GestureDetector(
                  child: CachedNetworkImage(
                    imageUrl: sourchat.icon ?? "",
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
                      backgroundColor:
                          Theme.of(context).accentColor.withOpacity(0.4),
                      child: Text(
                        sourchat.name[0],
                        style: TextStyle(fontSize: 25),
                      ),
                    ),
                  ),
                  onTap: () async {
                    await Application.router.navigateTo(
                      context,
                      Routes.networkingProfile,
                      routeSettings: RouteSettings(
                        arguments: sourchat.id,
                      ),
                    );
                  },
                ),
              ),
              title: Text(
                sourchat?.name ?? "Secure User Contact",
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
                    widget.chatModel.lastMessage,
                    style: TextStyle(
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              trailing: messageDate(),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 80),
              child: Divider(
                color: Colors.grey.withOpacity(0.5),
                thickness: 1,
              ),
            ),
          ],
        ),
      );
    }
  }

  Text messageDate() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    var date = widget.chatModel.timestamp;
    final aDate = DateTime(date.year, date.month, date.day);
    if (aDate == today) {
      return Text(DateFormat.Hm().format(widget.chatModel.timestamp));
    } else if (aDate == yesterday) {
      return Text("yesterday");
    } else {
      return Text(DateFormat.yMEd().format(aDate));
    }
  }
}
