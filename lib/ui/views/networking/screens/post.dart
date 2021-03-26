import 'dart:developer';

import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/mention_bloc/mention_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_bloc/post_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:image_picker/image_picker.dart';

class Post extends StatefulWidget {
  @override
  State<Post> createState() {
    return PostState();
  }
}

class PostState extends State<Post> {
  GlobalKey<FlutterMentionsState> key = GlobalKey<FlutterMentionsState>();
  @override
  void initState() {
    super.initState();
  }

  var mentionData = new List<Map<String, String>>();
  var selectedMentionData = new List<Map<String, String>>();
  var hashtagData = new List<Map<String, String>>();
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MentionBloc>(
          create: (context) => MentionBloc(),
        ),
        BlocProvider<PostBloc>(
          create: (context) => PostBloc(),
        ),
      ],
      child: _buildPage(context),
    );
  }

  _buildPage(BuildContext context) {
    return BlocConsumer<PostBloc, PostBlocState>(
        listener: (context, state) {},
        builder: (context, state) => Scaffold(
            appBar: AppBar(
              leading: BackButton(),
              brightness: Brightness.dark,
              centerTitle: true,
              title: Text(
                "New Post",
                style: TextStyle(color: Theme.of(context).textSelectionColor),
              ),
              iconTheme:
                  IconThemeData(color: Theme.of(context).textSelectionColor),
              elevation: 0.0,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.only(top: 10),
                        child: Image.asset('assets/images/userPhoto.png'),
                      ),
                      BlocConsumer<MentionBloc, MentionState>(
                          listener: (context, state) {
                            if (state is MentionListLoading) {}
                            if (state is UpdatedMentionList) {
                              this.mentionData = state.data;
                              this.mentionData.addAll(this.selectedMentionData);
                            }
                            if (state is UpdatedHashtagList) {
                              this.hashtagData = state.data;
                              this.hashtagData.addAll(this.selectedMentionData);
                            }
                          },
                          builder: (context, state) =>
                              _buildPostBox(context, state))
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              CupertinoIcons.photo,
                              color: Theme.of(context).accentColor,
                            ),
                            iconSize: 20.0,
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              CupertinoIcons.video_camera,
                              color: Theme.of(context).accentColor,
                            ),
                            iconSize: 32.0,
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              CupertinoIcons.smiley,
                              color: Theme.of(context).accentColor,
                            ),
                            iconSize: 20.0,
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final pickedFile = await ImagePicker()
                                .getImage(source: ImageSource.gallery);
                          },
                          icon: Icon(CupertinoIcons.paperplane_fill, size: 15),
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.resolveWith<Color>(
                              (Set<MaterialState> states) {
                                if (states.contains(MaterialState.pressed))
                                  return Theme.of(context).accentColor;
                                return Theme.of(context)
                                    .accentColor; // Use the component's default.
                              },
                            ),
                          ),
                          label: Text("Post"),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 5,
                )
              ],
            )));
  }

  List<Map<String, dynamic>> addIfNotExist(
      List<Map<String, String>> list, Map<String, String> item) {
    // for (var i = 0; i < list.length; i++) {

    // }
    print(item.toString());
    print(selectedMentionData.join('|').toString());

    print(item.values.toString());
    if (!list.contains(item)) selectedMentionData.add(item);
  }

  _postBox(BuildContext context) {}

  _buildPostBox(BuildContext context, MentionState state) {
    return Container(
      child: FlutterMentions(
        key: key,
        suggestionPosition: SuggestionPosition.Bottom,
        maxLines: 5,
        onSearchChanged: (
          trigger,
          value,
        ) {
          if (trigger == '@')
            BlocProvider.of<MentionBloc>(context).add(StartMention(value));
          else if (trigger == '#') {
            BlocProvider.of<MentionBloc>(context).add(StartHashtag(value));
          }
        },
        onMentionAdd: (data) => {addIfNotExist(selectedMentionData, data)},
        minLines: 1,
        decoration: InputDecoration(hintText: 'What\'s on your mind?'),
        mentions: [
          Mention(
              trigger: '@',
              style: TextStyle(
                color: Colors.blue,
              ),
              data: mentionData,
              matchAll: false,
              suggestionBuilder: (data) {
                return Column(
                  children: [
                    Divider(
                      color: Colors.black,
                    ),
                    Container(
                      padding: EdgeInsets.all(10.0),
                      // decoration: BoxDecoration(
                      //     color: Theme.of(context).secondaryHeaderColor),
                      child: Row(
                        children: <Widget>[
                          CircleAvatar(
                            backgroundImage: NetworkImage(
                              data['photo'],
                            ),
                          ),
                          SizedBox(
                            width: 20.0,
                          ),
                          Column(
                            children: <Widget>[
                              Text(data['full_name'],
                                  style: TextStyle(
                                    color: Colors.black,
                                  )),
                              Text('@${data['display']}',
                                  style: TextStyle(
                                    color: Colors.blue,
                                  )),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                );
              }),
          Mention(
            trigger: '#',
            style: TextStyle(
              color: Colors.blue[200],
            ),
            data: hashtagData,
            matchAll: false,
          )
        ],
      ),
    );
  }
}
