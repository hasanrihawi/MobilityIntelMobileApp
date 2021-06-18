import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class ImgPreview extends StatefulWidget {
  final String heroTag;
  final String imageUrl;
  final String thumbUrl;

  ImgPreview(this.heroTag, this.imageUrl, this.thumbUrl);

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
      body: Center(
        child: Container(
            child: PhotoView(
          heroAttributes: PhotoViewHeroAttributes(tag: widget.heroTag),
          loadingBuilder: (context, event) => Center(
              child: CachedNetworkImage(
            imageUrl: widget.thumbUrl,
            fit: BoxFit.fitHeight,
          )),
          imageProvider: NetworkImage(widget.imageUrl),
        )),
      ),
    );
  }
}
