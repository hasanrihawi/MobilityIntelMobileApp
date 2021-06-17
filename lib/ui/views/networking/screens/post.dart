import 'dart:io';

import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/mentionsRequest.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/mention_bloc/mention_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/networking_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_bloc/post_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/profile_bloc/profile_bloc.dart';
import 'package:MobilityIntelMobileApp/utils/ui/ui_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class Post extends StatefulWidget {
  final UserSocialSummary userInfo;
  final NetworkingBloc networkingBloc;
  final ProfileBloc profileBloc;
  Post({Key key, this.userInfo, this.networkingBloc, this.profileBloc})
      : super(key: key);

  @override
  State<Post> createState() {
    return PostState();
  }
}

class PostState extends State<Post> {
  GlobalKey<FlutterMentionsState> key = GlobalKey<FlutterMentionsState>();

  PostState();
  @override
  void initState() {
    super.initState();
  }

  var lastTypedvlaue = "";
  var mentionData = <Map<String, String>>[];
  var selectedMentionData = <Map<String, String>>[];
  var selectedHashtags = <Map<String, String>>[];
  var hashtagData = <Map<String, String>>[];
  AttachmentForAdd attachment;
  bool postButtonActive = false;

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
            Navigator.maybePop(context);
            widget.networkingBloc.add(LoadScreenDataEvent(0, 100, null));
            widget.profileBloc.add(
                ProfileLoadScreenDataEvent(widget.userInfo.user.referenceId));
          }
        },
        builder: (context, state) => Scaffold(
            appBar: AppBar(
              leading: BackButton(),
              brightness: Brightness.dark,
              centerTitle: true,
              title: Text(
                "New Post",
                style: TextStyle(
                    color: Theme.of(context).textSelectionTheme.selectionColor),
              ),
              iconTheme: IconThemeData(
                  color: Theme.of(context).textSelectionTheme.selectionColor),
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
                            if (widget.userInfo != null)
                              Padding(
                                padding: EdgeInsets.only(top: 10),
                                child: Container(
                                  height: 50.0,
                                  width: 50.0,
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        widget.userInfo?.user?.imageUrl ?? "",
                                    imageBuilder: (context, imageProvider) =>
                                        Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: imageProvider,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    placeholder: (context, url) =>
                                        CircularProgressIndicator(),
                                    errorWidget: (context, url, error) =>
                                        CircleAvatar(
                                      foregroundColor: Theme.of(context)
                                          .textSelectionTheme
                                          .selectionColor,
                                      backgroundColor: Theme.of(context)
                                          .accentColor
                                          .withOpacity(0.4),
                                      child: Text(
                                        widget.userInfo.user.fullName[0],
                                        style: TextStyle(fontSize: 18),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            else
                              Padding(
                                padding: EdgeInsets.only(top: 10),
                                child: CirculeLoading(50, 50),
                              ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Row(
                                children: [
                                  Text(
                                    widget.userInfo?.user?.fullName ?? "",
                                    style:
                                        TextStyle(fontWeight: FontWeight.w900),
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    '@' + widget.userInfo?.user?.businessName ??
                                        "",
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
                                addIfNotExistList(
                                    this.mentionData, selectedMentionData);
                              }
                              if (state is UpdatedHashtagList) {
                                this.hashtagData = state.data;
                                addIfNotExistList(
                                    this.hashtagData, selectedHashtags);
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
                                color: Theme.of(context)
                                    .textSelectionTheme
                                    .selectionColor,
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
                            onPressed: postButtonActive
                                ? () async {
                                    FocusScope.of(context)
                                        .requestFocus(FocusNode());
                                    final postBloc =
                                        BlocProvider.of<PostBloc>(context);

                                    PostForAdd postForAdd = PostForAdd(
                                        description:
                                            key.currentState.controller.text,
                                        mentions:
                                            selectedMentionData.map((item) {
                                          var mentionRequest =
                                              new MentionsRequest(
                                                  referenceId: item["id"],
                                                  name: item["full_name"]
                                                      .replaceAll("_", " "));

                                          return mentionRequest;
                                        }).toList());
                                    postBloc.add(SaveNewPostEvent(postForAdd));
                                  }
                                : null,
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

  void addselectedItems(Map<String, String> item) {
    // Distinguish between selected mentions and hashtag
    if (item["type"] == "mention") {
      addIfNotExist(selectedMentionData, item);
      // if (!selectedMentionData.map((r) => r["id"]).contains(item["id"])) {
      //   selectedMentionData.add(item);
      // }
    } else {
      addIfNotExist(selectedHashtags, item);
      // if (!selectedHashtags.contains(item)) selectedHashtags.add(item);
    }
  }

  List<Map<String, String>> addIfNotExist(
      List<Map<String, String>> store, Map<String, String> item) {
    if (!store.map((r) => r["id"]).contains(item["id"])) {
      store.add(item);
    }
    return store;
  }

  List<Map<String, String>> addIfNotExistList(
      List<Map<String, String>> store, List<Map<String, String>> item) {
    for (var i = 0; i < item.length; i++) {
      addIfNotExist(store, item[i]);
    }
    return store;
  }

  _buildPostBox(BuildContext context, MentionState state) {
    return Container(
      child: FlutterMentions(
        key: key,
        suggestionPosition: SuggestionPosition.Bottom,
        maxLines: 5,
        onEditingComplete: () {
          print('eee');
        },
        onSearchChanged: (
          trigger,
          value,
        ) {
          if (value.length > lastTypedvlaue.length) {
            if (trigger == '@')
              BlocProvider.of<MentionBloc>(context).add(StartMention(value));
            else if (trigger == '#') {
              BlocProvider.of<MentionBloc>(context).add(StartHashtag(value));
            }
          }
          lastTypedvlaue = value;
        },
        onMentionAdd: (data) => {addselectedItems(data)},
        onChanged: (text) {
          if (text.length > 0) {
            setState(() {
              postButtonActive = true;
            });
          } else {
            setState(() {
              postButtonActive = false;
            });
          }
        },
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
                          ClipOval(child: userImage(data)),

                          // CircleAvatar(
                          //   backgroundImage: userImage(data),
                          //   backgroundColor: Theme.of(context).accentColor,
                          // ),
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

  Widget userImage(Map<String, dynamic> data) {
    return CachedNetworkImage(
      placeholder: (context, url) {
        return new Container(
          child: Icon(Icons.account_circle),
          color: Theme.of(context).accentColor,
        );
      },
      fit: BoxFit.cover,
      width: 40,
      height: 40,
      imageUrl: data['photo'],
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
