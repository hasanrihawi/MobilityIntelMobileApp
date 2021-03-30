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
          imageProvider: NetworkImage(widget.imageUrl),
        )),
      ),
    );
  }
}
