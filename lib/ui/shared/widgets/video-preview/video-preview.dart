import 'package:MobilityIntelMobileApp/ui/shared/widgets/video-preview/video-item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPreview extends StatefulWidget {
  final String videoId;

  const VideoPreview({Key key, this.videoId}) : super(key: key);
  @override
  State<VideoPreview> createState() {
    return VideoPreviewState();
  }
}

class VideoPreviewState extends State<VideoPreview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attachment",
          style: TextStyle(
              color: Theme.of(context).textSelectionTheme.selectionColor),
        ),
        leading: BackButton(),
        brightness: Brightness.dark,
        centerTitle: true,
        iconTheme: IconThemeData(
            color: Theme.of(context).textSelectionTheme.selectionColor),
        elevation: 0.0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: VideoItems(
        videoPlayerController: VideoPlayerController.network(widget.videoId),
        looping: false,
        autoplay: false,
      ),
    );
  }
}
