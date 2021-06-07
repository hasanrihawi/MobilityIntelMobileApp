import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/ButtonCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/ContactCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/chatUsers_bloc/chatUsers_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectContact extends StatefulWidget {
  SelectContact({Key key}) : super(key: key);

  @override
  _SelectContactState createState() => _SelectContactState();
}

class _SelectContactState extends State<SelectContact> {
  bool loading = true;
  List<ChatModel> contacts = [ChatModel()];
  ChatUsersBloc bloc;

  @override
  void initState() {
    super.initState();
    var event = GetChatUsers();
    bloc = ChatUsersBloc();
    bloc.add(event);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatUsersBloc>(
        create: (context) => bloc,
        child: BlocConsumer<ChatUsersBloc, ChatUsersState>(
            listener: (context, state) {
              loading = false;
              if (state is GettingChatUsers) {
                loading = true;
              }
              if (state is ChatUsersArrived) {
                loading = false;
                contacts = state.users
                    .map((e) => ChatModel(
                        id: e.referenceId.toString(),
                        name: e.fullName,
                        icon: e.imageUrl,
                        businessName: e.businessName))
                    .toList();
              }
            },
            builder: (context, state) => _buildPage(context, state)));
  }

  _buildPage(BuildContext context, ChatUsersState state) {
    return Scaffold(
        appBar: AppBar(
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Select Contact",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Text(
              //   "256 contacts",
              //   style: TextStyle(
              //     fontSize: 13,
              //   ),
              // )
            ],
          ),
          actions: [
            // IconButton(
            //     icon: Icon(
            //       Icons.search,
            //       size: 26,
            //     ),
            //     onPressed: () {}),
          ],
        ),
        body: buildContactCards(state));
  }

  Widget buildContactCards(ChatUsersState state) {
    if (state is ChatUsersArrived) {
      if (state.users.length == 0) {
        return Container(
          padding: EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: MediaQuery.of(context).size.width / 8,
              right: MediaQuery.of(context).size.width / 8),
          child: Text(
            "You are not following any user yet, start following the member you want to talk to.",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Theme.of(context).textSelectionColor,
                fontWeight: FontWeight.w500,
                fontSize: 18),
          ),
        );
      } else
        return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              return ContactCard(
                contact: contacts[index],
              );
            });
    }
    return Center(
      child: CircularProgressIndicator(),
    );
  }
}
