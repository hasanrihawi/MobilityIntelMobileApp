import 'dart:io';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_bloc/post_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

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
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 10),
                          child: Image.asset('assets/images/userPhoto.png'),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Row(
                            children: [
                              Text(
                                "Hasan Rihawi",
                                style: TextStyle(fontWeight: FontWeight.w900),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                '@' + "Mobility",
                                style: TextStyle(fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      child: FlutterMentions(
                        key: key,
                        suggestionPosition: SuggestionPosition.Bottom,
                        maxLines: 8,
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
                        minLines: 2,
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
              if (state is AttachmentLoaded)
                Container(
                  padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                  width: 300,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.file(File(state.attachment.thumbUrl)),
                      Visibility(
                        visible: state.attachment.type == FileType.video,
                        child: IconButton(
                          icon: Icon(
                            CupertinoIcons.play_circle,
                            color: Theme.of(context).textSelectionColor,
                            size: 60,
                          ),
                          tooltip: 'Play',
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(left: 5, top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            _showPicker(context, FileType.image);
                          },
                          icon: Icon(
                            CupertinoIcons.photo,
                            color: Theme.of(context).accentColor,
                          ),
                          iconSize: 20.0,
                        ),
                        IconButton(
                          onPressed: () {
                            _showPicker(context, FileType.video);
                          },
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
                          // ignore: deprecated_member_use
                          final postBloc = BlocProvider.of<PostBloc>(context);
                          PostForAdd postForAdd = PostForAdd(
                              description: key.currentState.controller.text,
                              attachments: [postBloc.attachment],
                              topics: [TopicForAdd(name: "samsung")]);
                          postBloc.add(SaveNewPostEvent(postForAdd));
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
                height: 20,
              )
            ],
          ),
        ));
  }
}

void _showPicker(context, FileType fileType) {
  showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Container(
            child: new Wrap(
              children: <Widget>[
                new ListTile(
                    leading: new Icon(
                      Icons.photo_library,
                      color: Theme.of(context).accentColor,
                    ),
                    title: new Text('Gallery'),
                    onTap: () async {
                      if (fileType == FileType.image) {
                        final pickedFile = await ImagePicker()
                            .getImage(source: ImageSource.gallery);
                        attachFileEvent(context, pickedFile.path, fileType);
                      } else if (fileType == FileType.video) {
                        final pickedFile = await ImagePicker()
                            .getVideo(source: ImageSource.gallery);
                        attachFileEvent(context, pickedFile.path, fileType);
                      }
                      // _imgFromGallery();
                      Navigator.of(context).pop();
                    }),
                new ListTile(
                  leading: new Icon(
                    Icons.photo_camera,
                    color: Theme.of(context).accentColor,
                  ),
                  title: new Text('Camera'),
                  onTap: () async {
                    if (fileType == FileType.image) {
                      final pickedFile = await ImagePicker()
                          .getImage(source: ImageSource.camera);
                      attachFileEvent(context, pickedFile.path, fileType);
                    } else if (fileType == FileType.video) {
                      final pickedFile = await ImagePicker()
                          .getVideo(source: ImageSource.camera);
                      attachFileEvent(context, pickedFile.path, fileType);
                    }
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      });
}

Future<void> attachFileEvent(context, String url, FileType type) async {
  AttachmentForAdd attachment;
  if (type == FileType.video) {
    final videoThumbnailPath = await VideoThumbnail.thumbnailFile(
      video: url,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.JPEG,
      maxWidth:
          250, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
      quality: 75,
    );
    attachment =
        AttachmentForAdd(url: url, type: type, thumbUrl: videoThumbnailPath);
  } else
    attachment = AttachmentForAdd(url: url, type: type, thumbUrl: url);
  final event = new AttachmentAddedEvent(attachment);
  final bloc = BlocProvider.of<PostBloc>(context);
  bloc.add(event);
}
