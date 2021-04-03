import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class ImgPreview extends StatefulWidget {
  final String heroTag;
  final String imageUrl;

  ImgPreview(this.heroTag, this.imageUrl);

  @override
  createState() => _ImgPreviewState();
}

class _ImgPreviewState extends State<ImgPreview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attachment",
          style: TextStyle(color: Theme.of(context).textSelectionColor),
        ),
        leading: BackButton(),
        brightness: Brightness.dark,
        centerTitle: true,
        iconTheme: IconThemeData(color: Theme.of(context).textSelectionColor),
        elevation: 0.0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Center(
        child: Container(
            child: PhotoView(
          heroAttributes: PhotoViewHeroAttributes(tag: widget.heroTag),
          loadingBuilder: (context, event) => Center(
            child: Container(
              width: 40.0,
              height: 40.0,
              child: CircularProgressIndicator(),
            ),
          ),
          imageProvider: NetworkImage(widget.imageUrl),
        )),
      ),
    );
  }
}
