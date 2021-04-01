import 'dart:io';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/video-preview.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/mention_bloc/mention_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_bloc/post_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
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

  var mentionData = <Map<String, String>>[];
  var selectedMentionData = <Map<String, String>>[];
  var hashtagData = <Map<String, String>>[];
  AttachmentForAdd attachment;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VideoItems(
          videoPlayerController: VideoPlayerController.network(
              'https://assets.mixkit.co/videos/preview/mixkit-a-girl-blowing-a-bubble-gum-at-an-amusement-park-1226-large.mp4'),
          looping: false,
          autoplay: false,
        ),
        MultiBlocProvider(
          providers: [
            BlocProvider<MentionBloc>(
              create: (context) => MentionBloc(),
            ),
            BlocProvider<PostBloc>(
              create: (context) => PostBloc(),
            ),
          ],
          child: _buildPage(context),
        ),
      ],
    );
  }

  _buildPage(BuildContext context) {
    return BlocConsumer<PostBloc, PostBlocState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is AttachmentLoaded)
            attachment = state.attachment;
          else if (state is PostAddingError) {
            EasyLoading.showError(state.errorMessage,
                duration: Duration(seconds: 5));
          } else if (state is PostAdding) {
            EasyLoading.show(
                status: "Loading...", maskType: EasyLoadingMaskType.black);
          } else if (state is PostAdded) {
            attachment = null;
            key.currentState.controller.text = "";
            EasyLoading.showSuccess(
                "Your Post has been submitted successfully!",
                duration: Duration(seconds: 5));
          }
        },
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
                                    style:
                                        TextStyle(fontWeight: FontWeight.w900),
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
                        BlocConsumer<MentionBloc, MentionState>(
                            listener: (context, state) {
                              if (state is MentionListLoading) {}
                              if (state is UpdatedMentionList) {
                                this.mentionData = state.data;
                                this
                                    .mentionData
                                    .addAll(this.selectedMentionData);
                              }
                              if (state is UpdatedHashtagList) {
                                this.hashtagData = state.data;
                                this
                                    .hashtagData
                                    .addAll(this.selectedMentionData);
                              }
                            },
                            builder: (context, state) =>
                                _buildPostBox(context, state))
                      ],
                    ),
                  ),
                  if (attachment != null)
                    Container(
                      padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                      width: 300,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.file(File(attachment.thumbUrl)),
                          Visibility(
                            visible: attachment.type == FileType.video,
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
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              final postBloc =
                                  BlocProvider.of<PostBloc>(context);
                              PostForAdd postForAdd = PostForAdd(
                                description: key.currentState.controller.text,
                              );
                              postBloc.add(SaveNewPostEvent(postForAdd));
                            },
                            icon:
                                Icon(CupertinoIcons.paperplane_fill, size: 15),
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
              ),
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
