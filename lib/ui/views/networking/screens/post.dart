import 'dart:developer';

import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_bloc/post_bloc.dart';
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

  var data2 = [
    {
      'id': '61as61fsa',
      'display': 'fayeedP',
      'full_name': 'Fayeed Pawaskar',
      'photo':
          'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
    },
    {
      'id': '61asasgasgsag6a',
      'display': 'khaled',
      'full_name': 'DJ Khaled',
      // 'style': TextStyle(color: Colors.purple),
      'photo':
          'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
    },
    {
      'id': 'asfgasga41',
      'display': 'markT',
      'full_name': 'Mark Twain',
      'photo':
          'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
    },
    {
      'id': 'asfsaf451a',
      'display': 'JhonL',
      'full_name': 'Jhon Legend',
      'photo':
          'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
    },
  ];
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostBloc(),
      child: BlocConsumer<PostBloc, PostBlocState>(
        listener: (context, state) {},
        builder: (context, state) => _buildPage(context, state),
      ),
    );
  }

  _buildPage(BuildContext context, PostBlocState state) {
    return Scaffold(
        appBar: AppBar(
          leading: BackButton(),
          brightness: Brightness.dark,
          centerTitle: true,
          title: Text(
            "New Post",
            style: TextStyle(color: Theme.of(context).textSelectionColor),
          ),
          iconTheme: IconThemeData(color: Theme.of(context).textSelectionColor),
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
                  Container(
                    child: FlutterMentions(
                      key: key,
                      suggestionPosition: SuggestionPosition.Bottom,
                      maxLines: 5,
                      onSearchChanged: (
                        trigger,
                        value,
                      ) {
                        setState(() {
                          this.data2 = [
                            {
                              'id': '61as61fsa',
                              'display': 'Safwat_Ghannoum',
                              'full_name': 'Safwat Ghannoum',
                              'photo':
                                  'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
                            },
                            {
                              'id': '61as613fsa',
                              'display': 'hRihawi',
                              'full_name': 'Hasan Rihawi',
                              'photo':
                                  'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
                            },
                            {
                              'id': '61as613fsaa4',
                              'display': 'mDraow',
                              'full_name': 'Mohammad Draow',
                              'photo':
                                  'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
                            }
                          ];
                        });
                        print('again | $trigger | $value ');
                      },
                      minLines: 1,
                      decoration:
                          InputDecoration(hintText: 'What\'s on your mind?'),
                      mentions: [
                        Mention(
                            trigger: '@',
                            style: TextStyle(
                              color: Colors.blue,
                            ),
                            data: data2,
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
                          disableMarkup: true,
                          style: TextStyle(
                            color: Colors.blue,
                          ),
                          data: [
                            {'id': 'reactjs', 'display': 'reactjs'},
                            {'id': 'javascript', 'display': 'javascript'},
                          ],
                          matchAll: true,
                        )
                      ],
                    ),
                  ),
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
        ));
  }
}
